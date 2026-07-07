//
//  Loader.swift
//  testing
//
//  Created by Ratnakaram Rama Narasimha Raju on 21/06/26.
//




//enum LoaderState<T> {
//    case idle, loading, loaded(T), failed(String)
//}


enum States<T> {
    case idle, loading, sucess(T), failure(String)
}
