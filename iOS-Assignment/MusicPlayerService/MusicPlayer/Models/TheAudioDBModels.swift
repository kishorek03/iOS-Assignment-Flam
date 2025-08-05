import Foundation

// MARK: - TheAudioDB API Models

struct ArtistResponse: Codable {
    let artists: [Artist]?
}

struct Artist: Codable, Identifiable {
    let idArtist: String
    let strArtist: String
    let strBiographyEN: String?
    let strArtistThumb: String?
    let strArtistFanart: String?
    let strArtistFanart2: String?
    let strArtistFanart3: String?
    let strArtistFanart4: String?
    let strArtistBanner: String?
    let strArtistLogo: String?
    let strCountry: String?
    let strGenre: String?
    let strStyle: String?
    let strMood: String?
    let strWebsite: String?
    let strFacebook: String?
    let strTwitter: String?
    let strLastFMChart: String?
    let intFormedYear: String?
    let intBornYear: String?
    let intDiedYear: String?
    let strDisbanded: String?
    let strGender: String?
    let intMembers: String?
    
    var id: String { idArtist }
    
    var displayName: String {
        return strArtist.isEmpty ? "Unknown Artist" : strArtist
    }
    
    var biography: String {
        return strBiographyEN ?? "No biography available"
    }
    
    var thumbnailURL: String? {
        return strArtistThumb?.isEmpty == false ? strArtistThumb : nil
    }
    
    var bannerURL: String? {
        return strArtistBanner?.isEmpty == false ? strArtistBanner : nil
    }
}

struct AlbumResponse: Codable {
    let album: [Album]?
}

struct Album: Codable, Identifiable {
    let idAlbum: String
    let idArtist: String
    let strAlbum: String
    let strArtist: String
    let intYearReleased: String?
    let strStyle: String?
    let strGenre: String?
    let strLabel: String?
    let strReleaseFormat: String?
    let intSales: String?
    let strAlbumThumb: String?
    let strAlbumCDart: String?
    let strAlbumSpine: String?
    let strAlbum3DCase: String?
    let strAlbum3DFlat: String?
    let strAlbum3DFace: String?
    let strAlbum3DThumb: String?
    let strDescriptionEN: String?
    let strDescriptionDE: String?
    let strDescriptionFR: String?
    let strDescriptionCN: String?
    let strDescriptionIT: String?
    let strDescriptionJP: String?
    let strDescriptionRU: String?
    let strDescriptionES: String?
    let strDescriptionPT: String?
    let strDescriptionSE: String?
    let strDescriptionNL: String?
    let strDescriptionHU: String?
    let strDescriptionNO: String?
    let strDescriptionIL: String?
    let strDescriptionPL: String?
    let intLoved: String?
    let intScore: String?
    let intScoreVotes: String?
    let strReview: String?
    let strMood: String?
    let strTheme: String?
    let strSpeed: String?
    let strLocation: String?
    let strMusicBrainzID: String?
    let strMusicBrainzArtistID: String?
    let strAllMusicID: String?
    let strBBCReviewID: String?
    let strRateYourMusicID: String?
    let strDiscogsID: String?
    let strWikidataID: String?
    let strWikipediaID: String?
    let strGeniusID: String?
    let strLyricWikiID: String?
    let strMusicMozID: String?
    let strItunesID: String?
    let strAmazonID: String?
    let strLocked: String?
    
    var id: String { idAlbum }
    
    var displayName: String {
        return strAlbum.isEmpty ? "Unknown Album" : strAlbum
    }
    
    var displayArtist: String {
        return strArtist.isEmpty ? "Unknown Artist" : strArtist
    }
    
    var yearReleased: Int? {
        return Int(intYearReleased ?? "")
    }
    
    var thumbnailURL: String? {
        return strAlbumThumb?.isEmpty == false ? strAlbumThumb : nil
    }
    
    var description: String {
        return strDescriptionEN ?? "No description available"
    }
}

struct TrackResponse: Codable {
    let track: [Track]?
}

struct Track: Codable, Identifiable {
    let idTrack: String
    let idAlbum: String
    let idArtist: String
    let idLyric: String?
    let idIMVDB: String?
    let strTrack: String
    let strAlbum: String
    let strArtist: String
    let strArtistAlternate: String?
    let intCD: String?
    let intDuration: String?
    let strGenre: String?
    let strMood: String?
    let strStyle: String?
    let strTheme: String?
    let strDescriptionEN: String?
    let strDescriptionDE: String?
    let strDescriptionFR: String?
    let strDescriptionCN: String?
    let strDescriptionIT: String?
    let strDescriptionJP: String?
    let strDescriptionRU: String?
    let strDescriptionES: String?
    let strDescriptionPT: String?
    let strDescriptionSE: String?
    let strDescriptionNL: String?
    let strDescriptionHU: String?
    let strDescriptionNO: String?
    let strDescriptionIL: String?
    let strDescriptionPL: String?
    let strTrackThumb: String?
    let strTrack3DCase: String?
    let strTrackLyrics: String?
    let strMusicVid: String?
    let strMusicVidDirector: String?
    let strMusicVidCompany: String?
    let strMusicVidScreen1: String?
    let strMusicVidScreen2: String?
    let strMusicVidScreen3: String?
    let intMusicVidViews: String?
    let intMusicVidLikes: String?
    let intMusicVidDislikes: String?
    let intMusicVidFavorites: String?
    let intMusicVidComments: String?
    let intTrackNumber: String?
    let intLoved: String?
    let intScore: String?
    let intScoreVotes: String?
    let intTotalListeners: String?
    let intTotalPlays: String?
    let strMusicBrainzID: String?
    let strMusicBrainzAlbumID: String?
    let strMusicBrainzArtistID: String?
    let strLocked: String?
    
    var id: String { idTrack }
    
    var displayName: String {
        return strTrack.isEmpty ? "Unknown Track" : strTrack
    }
    
    var displayArtist: String {
        return strArtist.isEmpty ? "Unknown Artist" : strArtist
    }
    
    var displayAlbum: String {
        return strAlbum.isEmpty ? "Unknown Album" : strAlbum
    }
    
    var duration: TimeInterval {
        return TimeInterval(intDuration ?? "0") ?? 0
    }
    
    var trackNumber: Int? {
        return Int(intTrackNumber ?? "")
    }
    
    var thumbnailURL: String? {
        return strTrackThumb?.isEmpty == false ? strTrackThumb : nil
    }
    
    var musicVideoURL: String? {
        return strMusicVid?.isEmpty == false ? strMusicVid : nil
    }
    
    var lyrics: String? {
        return strTrackLyrics?.isEmpty == false ? strTrackLyrics : nil
    }
    
    var description: String {
        return strDescriptionEN ?? "No description available"
    }
} 