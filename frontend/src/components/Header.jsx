import styles from "./Header.module.css";
import { Link } from "react-router-dom";

export default function Header() {
  return (
    <header className={styles.header}>
      <h1>Vinylkollektiv</h1>
      <nav>
        <div className={styles.loginLink}>
            <Link to="/login">Login</Link>
        </div>
      </nav>
    </header>
  );
}
