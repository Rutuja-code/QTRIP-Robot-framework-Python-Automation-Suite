from typing import Dict as _Dict
from urllib.parse import urljoin as _urljoin
from urllib.parse import urlsplit as _urlsplit
from urllib.request import (
    HTTPRedirectHandler as _HTTPRedirectHandler,
    Request as _Request,
    build_opener as _build_opener,
)

from robot.api.deco import keyword


_ALLOWED_HOST = "qtripdynamic-qa-frontend.vercel.app"
_SECURITY_HEADERS = (
    "content-security-policy",
    "permissions-policy",
    "referrer-policy",
    "strict-transport-security",
    "x-content-type-options",
    "x-frame-options",
)


class _AllowedHostRedirectHandler(_HTTPRedirectHandler):
    def redirect_request(self, request, response, code, message, headers, new_url):
        parsed_url = _urlsplit(_urljoin(request.full_url, new_url))
        if parsed_url.scheme != "https" or parsed_url.hostname != _ALLOWED_HOST:
            raise ValueError("The security header check refused a redirect outside the allowed HTTPS host")
        return super().redirect_request(request, response, code, message, headers, new_url)


@keyword
def get_security_headers(url: str) -> _Dict[str, str]:
    parsed_url = _urlsplit(url)
    if parsed_url.scheme != "https" or parsed_url.hostname != _ALLOWED_HOST:
        raise ValueError(f"Security header checks are limited to https://{_ALLOWED_HOST}")

    request = _Request(url, method="GET")
    opener = _build_opener(_AllowedHostRedirectHandler())
    with opener.open(request, timeout=15) as response:
        response_url = _urlsplit(response.geturl())
        if response_url.scheme != "https" or response_url.hostname != _ALLOWED_HOST:
            raise ValueError("The security header check followed a redirect outside the allowed HTTPS host")

        return {
            name.lower(): value
            for name, value in response.headers.items()
            if name.lower() in _SECURITY_HEADERS
        }
