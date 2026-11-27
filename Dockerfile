# Image de génération : pandoc et LaTeX, avec les paquets et polices du modèle
FROM pandoc/latex:3.11
RUN tlmgr update --self \
 && tlmgr install tcolorbox titlesec fancyhdr lastpage booktabs \
      babel-french libertinus-fonts fira
