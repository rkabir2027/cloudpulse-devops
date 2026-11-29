from app.app import app                             # Imports our CloudPulse application


def test_homepage():                                # Defines a test for our homepage
    client = app.test_client()                      # Creates a simulated HTTP client
    response = client.get("/")                      # Sends a request to the homepage

    assert response.status_code == 200              # Cheack whether a condition is true
    assert b"CloudPulse" in response.data


def test_health_endpoint():
    client = app.test_client()
    response = client.get("/health")

    assert response.status_code == 200
    assert response.get_json() == {"status": "healthy"}


def test_invalid_endpoint():
    client = app.test_client()
    response = client.get("/invalid")

    assert response.status_code == 404                  # Requested resource was not found