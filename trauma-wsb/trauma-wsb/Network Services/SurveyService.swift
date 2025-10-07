//
//  SurveyService.swift
//  trauma
//
//  Created by Jakub Troka on 10/3/25.
//

import Foundation
import UIKit

// FIXME: Enrich error context
enum SurveyServiceError: Error {
    case serializationFailed
    case serverResponseError
    case noDataInResponse
    case unknown(Error)
}

enum SurveyServiceValue {
    case voivodeships
    case professions
}

protocol SurveyService {
    func sendSurvey(survey: Survey, completion: @escaping (Result<Data, Error>) -> Void)
    func getValues(for value: SurveyServiceValue) async -> [String: String]
}

class DefaultSurveyService: SurveyService {
    private let surveyServiceUrl: URL

    init(url: URL = URL(string: "https://trauma.neonum.net/survey")!) { // swiftlint:disable:this identifier_name
        self.surveyServiceUrl = url
    }

    func sendSurvey(survey: Survey, completion: @escaping (Result<Data, Error>) -> Void) {
        do {
            let jsonData = try JSONEncoder().encode(survey)
            var request = URLRequest(url: surveyServiceUrl)
            request.httpMethod = "POST"
            request.addValue("application/json", forHTTPHeaderField: "Content-Type")
            request.httpBody = jsonData


            let task = URLSession.shared.dataTask(with: request) { data, response, error in

                if let error = error {
                    completion(.failure(SurveyServiceError.unknown(error)))
                    return
                }
                // FIXME: Handle responses based on OpenAPI docs
                guard let httpResponse = response as? HTTPURLResponse, (200...299).contains(httpResponse.statusCode) else {
                    completion(.failure(SurveyServiceError.serverResponseError))
                    return
                }

                guard let data = data else {
                    completion(.failure(SurveyServiceError.noDataInResponse))
                    return
                }

                completion(.success(data))
            }

            task.resume()
        } catch {
            completion(.failure(SurveyServiceError.serializationFailed))
        }
    }

    func getValues(for value: SurveyServiceValue) async -> [String: String] {
        var result = [String: String]()
        var url = surveyServiceUrl.deletingLastPathComponent() // swiftlint:disable:this identifier_name

        switch value {
        case .professions:
                url = url.appendingPathComponent("dict/occupations")
        case .voivodeships:
                url = url.appendingPathComponent("dict/voivodeships")
        }

        do {
            let data = try await URLSession.shared.data(from: url)
            result = try JSONDecoder().decode([String: String].self, from: data.0)

        } catch {
            print("error \(error.localizedDescription)")
            return [:]
        }

        return result
    }
}
