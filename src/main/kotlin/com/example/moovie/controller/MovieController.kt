package com.example.moovie.controller

import com.example.moovie.model.Movie
import com.example.moovie.repository.MovieRepository
import org.springframework.web.bind.annotation.GetMapping
import org.springframework.web.bind.annotation.RequestMapping
import org.springframework.web.bind.annotation.RestController

@RestController
@RequestMapping("/api/movies")
class MovieController(private val movieRepository: MovieRepository) {

    @GetMapping
    fun getAllMovies(): List<Movie> {
        return movieRepository.findAll()
    }
}
