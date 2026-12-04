from services.FilmService import FilmService
from services.SupportService import SupportService


class RecordingApiClient:
    def __init__(self, response):
        self.response = response
        self.calls = []

    def get(self, path, **kwargs):
        self.calls.append(("GET", path, kwargs))
        return self.response

    def delete(self, path, **kwargs):
        self.calls.append(("DELETE", path, kwargs))


def test_deleting_film_removes_associated_supports_first():
    api_client = RecordingApiClient(
        [
            {"idFilm": "film-1", "idSupportType": 1, "idSupport": 12},
            {"idFilm": "film-1", "idSupportType": 2, "idSupport": 34},
        ]
    )
    service = FilmService(
        api_client,
        genreService=None,
        classificationService=None,
        actorService=None,
        supportService=SupportService(api_client),
        supportTypeService=None,
    )

    service.deleteFilm("film-1")

    assert api_client.calls == [
        ("GET", "/supports/film/film-1", {}),
        ("DELETE", "/supports/12", {}),
        ("DELETE", "/supports/34", {}),
        ("DELETE", "/films/film-1", {}),
    ]
