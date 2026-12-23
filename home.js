'use strict';
// Preserve deep links from the first version of the portfolio.
const oldProjectLinks={retention:'subscription-health.html',pathplan:'pathplan.html',operations:'workflow-redesign.html',investment:'investment-analysis.html'};
function redirectLegacyProject(){const page=oldProjectLinks[location.hash.slice(1)];if(page)location.replace(page)}
redirectLegacyProject();window.addEventListener('hashchange',redirectLegacyProject);
