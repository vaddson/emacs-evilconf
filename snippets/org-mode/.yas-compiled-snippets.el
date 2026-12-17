;;; "Compiled" snippets and support files for `org-mode'  -*- lexical-binding:t -*-
;;; Snippet definitions:
;;;
(yas-define-snippets 'org-mode
                     '(("_tr" "#+transclude: $0\n" "Transclusion" nil
                        nil nil
                        "/home/vadim/.config/emacs-vanilla/snippets/org-mode/transclusion.org"
                        nil nil)
                       ("tangle_"
                        "#+begin_src ${1:language} :tangle ${2:filename} :noweb yes\n$0\n#+end_src\n"
                        "Tangle" nil nil nil
                        "/home/vadim/.config/emacs-vanilla/snippets/org-mode/tangle.org"
                        nil nil)
                       ("_src"
                        "#+begin_src ${1:} ${2::eval no}\n$0\n#+end_src"
                        "_src" nil nil nil
                        "/home/vadim/.config/emacs-vanilla/snippets/org-mode/src.org"
                        nil nil)
                       ("rust_tangle_"
                        "#+begin_src rust :tangle ${1:filename}.rs :noweb yes\n$0\n#+end_src\n"
                        "Rust Tangle" nil nil nil
                        "/home/vadim/.config/emacs-vanilla/snippets/org-mode/rust_tangle.org"
                        nil nil)
                       ("restclient_mos"
                        "#+name: ${1:json_result}\n#+begin_src restclient :results value :wrap export json :cache yes\n$0\n#+end_src\n\n#+begin_src python :var json_result=$1 :results pp :wrap export js :hidden\ndef vals(container, *fields):\n    return [container[field] for field in fields]\n\nimport json\ndata = json.loads(json_result)\nreturn [\n    vals(doc, \"id\", \"index\", \"title\", \"url\", \"rank\")\n    for doc in data[\"results\"]\n]\n#+end_src\n"
                        "Rest Client for Mos" nil nil nil
                        "/home/vadim/.config/emacs-vanilla/snippets/org-mode/restclient_mos.org"
                        nil nil)
                       ("restclient_json_analyse"
                        "#+name: ${1:json_result}\n#+begin_src restclient :results value :wrap export json :cache yes :hidden\n$0\n#+end_src\n\n#+begin_src python :var json_result=$1 :results output :wrap \"src json :eval no\" :hidden\ndef vals(container, *fields):\n    return {field: container[field] for field in fields}\n\nimport json\ndata = json.loads(json_result)\nprint(json.dumps(data, ensure_ascii=False, indent=4))\n#+end_src\n"
                        "Rest Client Json with Analysation" nil nil
                        nil
                        "/home/vadim/.config/emacs-vanilla/snippets/org-mode/restclient_json_analyse.org"
                        nil nil)
                       ("restclient_json_"
                        "#+begin_src restclient :results value :wrap \"src json :eval no\"\n$0\n#+end_src\n"
                        "Rest Client Json" nil nil nil
                        "/home/vadim/.config/emacs-vanilla/snippets/org-mode/restclient_json.org"
                        nil nil)
                       ("restclient_"
                        "#+begin_src restclient\n$0\n#+end_src"
                        "Rest Client" nil nil nil
                        "/home/vadim/.config/emacs-vanilla/snippets/org-mode/restclient"
                        nil nil)
                       ("python_tangle_"
                        "#+begin_src python :tangle ${1:filename}.py :noweb yes\n$0\n#+end_src\n"
                        "Python Tangle" nil nil nil
                        "/home/vadim/.config/emacs-vanilla/snippets/org-mode/python_tangle.org"
                        nil nil)
                       ("postman_"
                        "# {{{ Помещаем URL без параметров сюда: }}}\n\n#+name: url\nGET ${https://www.aaa.ru}\n\n# {{{ URL-параметры размещаем в этой таблице: }}}\n\n#+name: params\n| param | значение |\n|       |          |\n\n#+name: quoted\n#+begin_src python :var url=url :var params=params :results raw drawer :exports results\nfrom urllib.parse import quote, unquote\nurl = url.strip()\nvals = [f\"{k}={quote(unquote(str(v)))}\" for k, v in params if k]\nreturn \"?\".join([url, \"&\".join(vals)]) if vals else url\n#+end_src\n\n# {{{ Получаем ответ (C-c C-c): }}}\n\n#+begin_src restclient :var request=quoted :exports none\n:request\n#+end_src\n"
                        "Postman Simulator Simple" nil nil nil
                        "/home/vadim/.config/emacs-vanilla/snippets/org-mode/postman_simple"
                        nil nil)
                       ("jpostman_"
                        "# {{{ Помещаем URL без параметров сюда: }}}\n\n#+name: url\nGET ${https://www.aaa.ru}\n\n# {{{ URL-параметры размещаем в этой таблице: }}}\n\n#+name: params\n| param | значение |\n|       |          |\n\n#+name: quoted\n#+begin_src python :var url=url :var params=params :results raw drawer :exports results\nfrom urllib.parse import quote, unquote\nurl = url.strip()\nvals = [f\"{k}={quote(unquote(str(v)))}\" for k, v in params if k]\nreturn \"?\".join([url, \"&\".join(vals)]) if vals else url\n#+end_src\n\n# {{{ Получаем ответ (C-c C-c) и ... }}}\n\n#+begin_src bash :var request=quoted :results raw :exports none\necho \"#+name: result\"\necho \"#+begin_export json\"\ncurl -X$request\necho\necho \"#+end_export\"\n#+end_src\n\n# {{{ ... и курочим json-результат (C-c C-c): }}}\n\n#+begin_src python :var text=result :results pp :exports results\nimport json\ndata = json.loads(text)\nreturn data\n#+end_src\n"
                        "Postman Simulator JSON" nil nil nil
                        "/home/vadim/.config/emacs-vanilla/snippets/org-mode/postman_json"
                        nil nil)
                       ("_plant"
                        "#+begin_src plantuml ${3::file} $0\n@start${1:uml}\nskinparam shadowing false\n'skinparam dpi 200\n'left to right direction\n\n\n\n@end${2:uml}\n#+end_src"
                        "plantuml" nil nil nil
                        "/home/vadim/.config/emacs-vanilla/snippets/org-mode/plantuml.org"
                        nil nil)
                       ("_ql"
                        "$0#+begin: org-roam-ql :query (${1:}) :columns (${2:title tags}) :sort ${3:title} :take ${4:nil} :no-link ${5:nil}\n#+end:\n"
                        "org-roam-ql" nil nil nil
                        "/home/vadim/.config/emacs-vanilla/snippets/org-mode/org-roam-ql.org"
                        nil nil)
                       ("mermaid_"
                        "#+begin_src mermaid\n$0\n#+end_src\n"
                        "mermaid" nil nil nil
                        "/home/vadim/.config/emacs-vanilla/snippets/org-mode/mermaid.org"
                        nil nil)
                       ("_meet"
                        "$1** Участники\n\n   - $0\n\n** Вводная\n\n   ...\n\n** Материалы\n\n   ...\n\n** Результаты\n\n   -\n"
                        "_meet" nil nil nil
                        "/home/vadim/.config/emacs-vanilla/snippets/org-mode/meeting.org"
                        nil nil)
                       ("_mpl"
                        "import matplotlib.pyplot as plt\n\nx = [\"a\", \"b\", \"c\"]\ny = [1, 3, 2]\n\n# plt.clf()  # Clear plot.\n# plt.ioff()  # Use with plt.savefig().\nplt.grid()\n\nplt.plot(x, y, color='black', marker='o', label='any data')\n\n# plt.tick_params(axis='both', which='major', labelsize=8)\n# plt.xticks(rotation=90)\n# plt.gcf().axes[0].yaxis.get_major_formatter().set_scientific(False)\n# plt.yscale(\"log\")\nplt.tight_layout()\nplt.legend()\n\n# plt.savefig(out_file)  # Use wuth plt.ioff().\nplt.show()\n"
                        "matplotlib" nil nil nil
                        "/home/vadim/.config/emacs-vanilla/snippets/org-mode/matplotlib.org"
                        nil nil)
                       ("_latex"
                        "#+begin_export latex\n$0\n#+end_export\n"
                        "_latex export" nil nil nil
                        "/home/vadim/.config/emacs-vanilla/snippets/org-mode/latex.org"
                        nil nil)
                       ("haskell_tangle_"
                        "#+begin_src haskell :tangle ${1:filename}.hs :noweb yes\n$0\n#+end_src\n"
                        "Haskell Tangle" nil nil nil
                        "/home/vadim/.config/emacs-vanilla/snippets/org-mode/haskell_tangle.org"
                        nil nil)
                       ("haskell_"
                        "#+begin_src haskell\n$0\n#+end_src\n"
                        "haskell" nil nil nil
                        "/home/vadim/.config/emacs-vanilla/snippets/org-mode/haskell.org"
                        nil nil)
                       ("_example"
                        "#+begin_example ${1:}\n$0\n#+end_example"
                        "_example" nil nil nil
                        "/home/vadim/.config/emacs-vanilla/snippets/org-mode/example.org"
                        nil nil)
                       ("_cpp"
                        "#+begin_src C++ :includes iostream string ${1:} :results output\n${0:std::cout << \"Hello!\";}\n#+end_src"
                        "_cpp" nil nil nil
                        "/home/vadim/.config/emacs-vanilla/snippets/org-mode/cpp.org"
                        nil nil)))


;;; Do not edit! File generated at Thu Dec 17 10:18:45 2026
