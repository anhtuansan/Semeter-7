import React from 'react'
import "./header.css"
import Container from 'react-bootstrap/Container';
import Nav from 'react-bootstrap/Nav';
import Navbar from 'react-bootstrap/Navbar';
import NavDropdown from 'react-bootstrap/NavDropdown';
import Home from '../home/Home';

const Header = () => {
    return (
        <div class="thanhNav">
      <Navbar expand="lg" className="navbar navbar-custom">
      <Container>
        <Navbar.Brand href="#home">Store ECO</Navbar.Brand>
        <Navbar.Toggle aria-controls="basic-navbar-nav" />
        <Navbar.Collapse id="basic-navbar-nav">
          <Nav className="ms-auto">
            <Nav.Link href="#home">Thông báo</Nav.Link>
            <Nav.Link href="#about">Hỗ trợ </Nav.Link>
            <Nav.Link href="#contact">Tiếng việt</Nav.Link>
            <Nav.Link href="#contact">Đăng kí</Nav.Link>
            <Nav.Link href="#contact">Đăng nhập</Nav.Link>
          </Nav>
        </Navbar.Collapse>

      </Container>
    </Navbar>
   
        </div>
    )  
}

export default Header