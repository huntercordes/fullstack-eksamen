import { Routes, Route } from "react-router";
import Header from "./components/Header";
import LoginPage from "./pages/LoginPage";
import HomePage from "./pages/HomePage";
import ProfilePage from "./pages/ProfilePage";

function App() {
  return (
    <>
      <Header />
      <Routes>
        {/* Slå til, når login virker rigtigt (så erstattes "/" af ProtectedRoute):
        <Route path="/" element={<Navigate to="/login" replace />} />
        */}
        <Route path="/login" element={<LoginPage />} />
        <Route path="/" element={<HomePage />} />
        <Route path="/profile" element={<ProfilePage />} />
      </Routes>
    </>
  );
}

export default App;