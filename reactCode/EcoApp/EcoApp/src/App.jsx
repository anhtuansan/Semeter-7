import { useState } from 'react'
import 'bootstrap/dist/css/bootstrap.min.css';
import './App.css'

import Home from './components/home/Home'
import About from './components/about/About'
import Detail from './components/detail/Detail';
import Nav from './components/nav/Nav';

function App() {
  const [count, setCount] = useState(0)

  return (
    <>
      <Nav/>
      <Home/>
      <Detail/>
    </>
  )
}

export default App
