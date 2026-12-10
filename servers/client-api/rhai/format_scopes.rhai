// Extract roles array into space-separated scope field
fn process_request(request) {
  let claims = request.context[Router.APOLLO_AUTHENTICATION_JWT_CLAIMS];
  let scope = "";
  if claims != () {
    let roles = claims["roles"];
    if roles != () {
      if roles.len >= 1 {
        scope = roles[0];
      }
      if roles.len >= 2 {
        for i in 1..roles.len() {
          scope += ' ';
          scope += roles[i];
        }
      }
    }
    claims["scope"] = scope;
    request.context[Router.APOLLO_AUTHENTICATION_JWT_CLAIMS] = claims;
  }
};
