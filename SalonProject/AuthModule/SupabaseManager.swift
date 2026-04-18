//
//  SupabaseManager.swift
//  SalonProject
//
//  Created by Prabh on 15/02/26.
//
import Supabase
import Foundation

final class SupabaseManager{
    
    static let shared = SupabaseManager()
    
    let client:SupabaseClient
    private init() {
        client = SupabaseClient(supabaseURL: URL(string:"https://dblsfcowfilakzrigooa.supabase.co")!, supabaseKey: "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImRibHNmY293ZmlsYWt6cmlnb29hIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzA2NzM4NzIsImV4cCI6MjA4NjI0OTg3Mn0.Pssom5RlRfU8AtXdRWv17j9py3C4WrSb3vNw5cYRVhk")
    }
}
