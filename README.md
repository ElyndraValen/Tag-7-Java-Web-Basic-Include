# Tag 7 – Include-Action vs Include-Direktive

**Java Web Basic – Tag 7 von 10**
**Blogbeitrag:** https://www.java-developer.online/tag-7-include-action-include-direktive/

Das Projekt enthält die Beispiele aus dem Beitrag als lauffähige Web-Anwendung:

- `<%@ include file="..." %>` – Include-Direktive, Compile-Time: Header, Footer, Meta-Tags, Analytics, Konstanten
- `<jsp:include page="..." />` – Include-Action, Runtime: User-Info, Product-Cards, Widgets, Templates
- Parameter mit `<jsp:param>`, Default-Werte und Validierung in Komponenten
- Dynamische Includes (nach Rolle, per EL-Pfad, per Servlet)
- Scope-Verhalten, Include-Chain, Buffer-Flushing, Request-Wrapping
- Template-, Komponenten- und Layout-Pattern

## Voraussetzungen

- JDK 17 oder neuer (der Kurs nutzt JDK 21)
- Maven 3.8+
- Payara Server 6 oder Payara Micro 6 (Jakarta EE 10)
- Optional: Apache NetBeans 22+

## Schnellstart

```bash
mvn clean package
# → target/tag07-include.war
```

**Payara Server 6:**

```bash
asadmin deploy target/tag07-include.war
# → http://localhost:8080/tag07-include/
```

In NetBeans: Projekt öffnen, Payara 6 als Server wählen, *Run*.

**Payara Micro (ohne Installation):**

```bash
java -jar payara-micro-6.2024.10.jar --deploy target/tag07-include.war --port 8080 --nocluster
# → http://localhost:8080/tag07-include/
```

Die Startseite verlinkt alle Beispiele. Für die rollenabhängigen Beispiele über
`/login` als Admin, Developer oder User einloggen, `/logout` meldet wieder ab.

## Beispiele

| URL | Abschnitt im Beitrag | Was du siehst |
|---|---|---|
| `/` (`index.jsp`) | Praktisches Beispiel: Beide in Action | Header/Footer per Direktive, User-Info per Action mit `context=Homepage` |
| `/products.jsp` | Parameter übergeben | `productCard.jsp` dreimal mit unterschiedlichen `<jsp:param>` |
| `/dashboard.jsp` | Conditional Include | Widget nach `currentUser.role` |
| `/dashboard-param.jsp?widgetType=statistics` | Include mit EL-Expression | Include-Pfad aus Request-Parameter |
| `/hybrid.jsp` | Best Practice #1 + #3 | Hybride Strategie, explizite Parameter |
| `/scope.jsp` | Best Practice #6 | Request-Scope geteilt, Page-Scope nur bei der Direktive |
| `/chain.jsp` | Technik #1 | Verschachteltes Include (header → navigation) |
| `/dashboard-servlet.jsp` | Technik #2 | `<jsp:include page="/widget" />` → `WidgetServlet` |
| `/flush.jsp` | Technik #4 | `flush="true"` committet die Response |
| `/wrapper` | Technik #5 | Include mit `ParameterRequestWrapper` |
| `/template-products.jsp` | Pattern #1 | Template mit `contentPage`-Parameter |
| `/components.jsp` | Pattern #2 + Best Practice #4 | `Button.jsp`, Fehlermeldung bei fehlenden Parametern |
| `/page?layout=main\|sidebar\|fullwidth\|admin` | Pattern #3 | `PageServlet` wählt das Layout |
| `/usercard.jsp` | Quiz-Lösung Frage 3 | `userCard.jsp` mit Parametern aus der Session |
| `/faq.jsp` | FAQ 1, FAQ 5, Quiz-Lösung Frage 2 | Variable vor Direktive, `config.jsp`, Request-Attribut aus Include |

**Hot-Reload selbst ausprobieren** (Mini-Challenge): Auf einem Payara Server im
Entwicklungsmodus (NetBeans, *Deploy on Save*) eine Komponente unter
`WEB-INF/components/` ändern und neu laden. Danach `WEB-INF/includes/header.jsp`
ändern und beobachten, welche Seiten neu übersetzt werden.

## Projektstruktur

```
jakarta-web-basic-tag07-include/
├── pom.xml
└── src/
    ├── main/java/com/fleetdata/
    │   ├── controller/
    │   │   ├── LoginServlet.java          # Demo-Login (/login, /logout), nicht im Beitrag
    │   │   ├── PageServlet.java           # Pattern #3: Layout-Auswahl
    │   │   ├── WidgetServlet.java         # Technik #2: Widget nach Rolle
    │   │   └── WrapperDemoServlet.java    # Technik #5: Aufruf des Wrappers
    │   ├── model/User.java                # Bean für ${sessionScope.currentUser}
    │   └── wrapper/ParameterRequestWrapper.java
    ├── main/webapp/
    │   ├── index.jsp, products.jsp, dashboard*.jsp, hybrid.jsp, scope.jsp,
    │   │   chain.jsp, flush.jsp, template-products.jsp, components.jsp,
    │   │   usercard.jsp, faq.jsp, avatar.svg
    │   └── WEB-INF/
    │       ├── web.xml, payara-web.xml
    │       ├── includes/     # statisch, <%@ include %>: header, footer, meta-tags, analytics, config …
    │       ├── components/   # dynamisch, <jsp:include>: userInfo, notifications, productCard, Button, userCard
    │       ├── widgets/      # adminWidget, developerWidget, userWidget, statistics
    │       ├── templates/template.jsp
    │       ├── layouts/      # main, sidebar, fullwidth, admin
    │       └── content/      # productsContent, myContent
    └── test/java/com/fleetdata/   # JUnit 5: ParameterRequestWrapper, PageServlet
```

## Abweichungen vom Blogbeitrag

- **Paketnamen** wie im Beitrag (`com.fleetdata.controller`, `com.fleetdata.wrapper`). `PageServlet` hat dort kein Paket und liegt hier in `com.fleetdata.controller`. Die Maven-groupId ist wie im ganzen Kurs `com.javafleet`.
- **`User`-Bean und `LoginServlet`** stehen nicht im Beitrag (er setzt `sessionScope.currentUser` aus Tag 6 voraus). Das Login setzt außerdem `userRole`, weil das `WidgetServlet` diesen Namen liest, die JSPs dagegen `currentUser.role`.
- **`userInfo.jsp`** liegt unter `WEB-INF/components/` und nicht unter `WEB-INF/includes/`. Der Beitrag nutzt beide Pfade, maßgeblich ist hier die Verzeichnisstruktur aus Best Practice #2. Die Default-Werte (`showAvatar`, `avatarSize`) aus Best Practice #4 sind dort eingebaut.
- **`productCard.jsp`** kombiniert die volle Karte mit der Validierung aus Best Practice #4.
- **`WidgetServlet`** ruft `include()` statt `forward()` auf. Mit `forward()` verwirft Payara den bereits gepufferten Teil der `dashboard-servlet.jsp` (Header, Überschrift) und schließt die Response, sodass nur das Widget ankommt (getestet). Ein Servlet, das per `<jsp:include>` eingebunden wird, darf nicht forwarden.
- **Namenskonflikt (Best Practice #6):** Der Beitrag sagt, `<c:set var="title">` in einer per `<jsp:include>` eingebundenen `sidebar.jsp` überschreibe "Main Page". Das stimmt nicht: `<c:set>` schreibt in den Page-Scope, und die eingebundene JSP hat einen eigenen. Überschrieben wird nur bei `<%@ include %>`. `scope.jsp` zeigt beide Fälle nebeneinander.
- **Dynamischer Include-Pfad** (`/WEB-INF/widgets/${param.widgetType}.jsp`): Hier sind nur bekannte Widget-Namen erlaubt. Ohne diese Prüfung bestimmt der Aufrufer per URL, welche JSP eingebunden wird. Aus demselben Grund akzeptiert `PageServlet` nur die vier Layouts `main`, `sidebar`, `fullwidth`, `admin`, alles andere fällt auf `main` zurück.
- **`hybrid.jsp`** übergibt die Parameter aus Best Practice #3 (`userId`, `showAvatar`, `context`) statt des nackten Includes, das der Beitrag dort selbst als "SCHLECHT" markiert.
- **Weitere Seiten**: Für Listings ohne eigene Seite gibt es `dashboard-param.jsp`, `dashboard-servlet.jsp` (im Beitrag ebenfalls `dashboard.jsp`), `template-products.jsp` (im Beitrag `products.jsp`), `scope.jsp` / `chain.jsp` / `usercard.jsp` (im Beitrag jeweils `main.jsp`), `flush.jsp`, `components.jsp`, `faq.jsp`. Die Dateien aus dem Wurzelverzeichnis des Beitrags (`/header.jsp`, `/included.jsp`, `/include.jsp`) liegen unter `WEB-INF/includes/` (`pageTitle.jsp`, `included.jsp`, `include.jsp`), damit man sie nicht direkt per URL aufrufen kann. Der Header aus Technik #1 heißt `chainHeader.jsp`, weil `header.jsp` schon der Fleet-Data-Header ist.
- **Startseite** hat zusätzlich eine Linkliste zu allen Beispielen.
- **`web.xml`** setzt zwei Dinge, die der Beitrag nicht zeigt:
  - `jakarta.servlet.jsp.jstl.fmt.fallbackLocale = de-DE`: Ohne `Accept-Language`-Header gibt `<fmt:formatNumber type="currency">` die Zahl sonst unformatiert aus (`1299.99` statt `1.299,99 €`).
  - `<page-encoding>UTF-8</page-encoding>` für alle JSPs: Fragmente ohne eigene `page`-Direktive (z. B. `meta-tags.jsp`) würden sonst als ISO-8859-1 gelesen, Umlaute und Gedankenstriche kämen kaputt an.
- **JSTL** ist `provided`, weil Payara 6 JSTL 3.0 mitbringt. Die Taglib-URIs bleiben wie im Beitrag (`http://java.sun.com/jsp/jstl/core`). Payara akzeptiert sie, neu sind `jakarta.tags.core` / `jakarta.tags.fmt`.
- **Nicht umgesetzt:**
  - das `jetty-jspc-maven-plugin` (Lösung 2 in Best Practice #5): Es ist ein Jetty-Plugin und passt nicht zu Payara.
  - der Fragment-Include mit Anker (`fullPage.jsp#content`, Technik #3): Der Beitrag sagt selbst, dass nicht alle Container das unterstützen.
  - die Mini-Challenge (Alert/Card): Der Beitrag enthält dafür keine Musterlösung. `Button.jsp` aus Pattern #2 ist vorhanden.
- Die Header-Links **About** und **Contact** führen wie im Beitrag ins Leere (404).

**Hinweis Sicherheit:** Wie im Beitrag werden `${param.…}`-Werte ungefiltert ausgegeben. Für echte
Anwendungen gehört dort `<c:out value="${param.x}"/>` hin (Tag 8, JSTL), sonst ist XSS möglich.
