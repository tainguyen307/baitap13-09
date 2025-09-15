package vn.iostar.service.impl;

import java.util.List;

import org.springframework.stereotype.Service;

import vn.iostar.entity.Video;
import vn.iostar.repository.VideoRepository;
import vn.iostar.service.VideoService;

@Service
public class VideoServiceImpl implements VideoService {
    private final VideoRepository videoRepository;
    public VideoServiceImpl(VideoRepository videoRepository) {
        this.videoRepository = videoRepository;
    }
    
    @Override
    public List<Video> findAll() {
        return videoRepository.findAll();
    }

    @Override
    public Video save(Video video) {
        return videoRepository.save(video);
    }

    @Override
    public void deleteById(Long id) {
        videoRepository.deleteById(id);
    }

    @Override
    public List<Video> search(String keyword) {
        return videoRepository.findByTitleContaining(keyword);
    }

    @Override
    public Video findById(Long id) {
        // TODO Auto-generated method stub
        return videoRepository.findById(id).orElse(null);
    }
}
