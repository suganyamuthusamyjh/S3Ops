// Assignment groups offered in the Ticket Intelligence Hub ServiceNow filter.
// The list doubles as a whitelist: only these names are ever placed in a ServiceNow query.
export const ALL_GROUPS = 'All of the above';

export const ASSIGNMENT_GROUPS = [
  'MGD-ITOPS-JHAS-APPS-IPRC',
  'LIFE-CLNTSRV-IPCRA',
  'USI_LFS-IPCRA-GBL',
  'MGD_REM-IPRC-USA',
  'US-US-TECH-JIRA-SUPPORT-IPR-USA',
  'USAN-ACT-IPR',
  'MGD-USAN-PENSYS-IPR',
  'MGD-LIFE-LCS-IPCRA-USA',
  'LTC-RCLAIMS-IPCRA',
  'LIFE-ARIC-N',
  'LIFE-LCS-IPCRA',
  'LTC-GCLAIMS-IPR',
  'LTC-NSCC-IP',
  'LTC-CLTC-IP',
  'LTC-RLTF-IPC',
  'USAN-PENPAR-IPR',
  'US-LTC-CSC-IPR-USA',
  'LTC-BEACON-IP',
  'LTC-GLTC-IPR',
  'LTC-LIFEPRO-IPR',
  'MGD-CNTMGMT-IPRC-NA',
  'US-FINMGD-SUPPORT-IPR-USA',
  'MGD_DBA-IPRC-USA',
  'US-CHIPS-SUPPORT-IPR-USA',
  'US-IF_ILLUSTR-SUPPORT-IPR-USA',
  'US-MAGNASTAR-SUPPORT-IPR-USA',
  'US-TNTMINIGRP-SUPPORT-IPR-USA',
  'LIFE-TNT-MAINFRM-IP',
  'US-TNTPYMNTAPPS-SUPPORT-IPR-USA',
  'US-OPAL-SUPPORT-IPR-USA',
  'CSINFOTRAN-SUPPORT-IP-USA',
  'US-POLICYHIST-SUPPORT-IPR-USA',
  'US-LIFESUMMARY-SUPPORT-IPR-USA',
  'USI_PS-IP-CAN',
  'LIFE-V21-IPC',
  'US-FININF-SUPPORT-IPR-USA',
  'US-KEYPLUS-SUPPORT-IPR-USA',
  'US-TAXREPORT-SUPPORT-IPR-USA',
  'ARCHITECTURE-SUPPORT-IP-USA',
  'US-CLIENTINDEX-SUPPORT-IPR-USA',
];

export const STATE_FILTERS = {
  all: { label: 'All states', query: '' },
  resolved: { label: 'Resolved & Closed', query: 'incident_stateIN6,7' },
  open: { label: 'Open (not resolved)', query: 'incident_stateNOT IN6,7,8' },
};

// Assignment groups offered in the Self-Service Hub request intake filter (also a query whitelist).
export const REQUEST_GROUPS = [
  'LIFE-CLNTSRV-IPCRA',
  'FINMGD-REQUEST-R-USA',
];

export const TASK_APPLICATIONS = ['1099PRO'];

export const REQUEST_STATE_FILTERS = {
  all: { label: 'All states', query: '' },
  open: { label: 'Open (active)', query: 'active=true' },
  closed: { label: 'Closed', query: 'active=false' },
};
