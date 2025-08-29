import React from 'react'
import "./about.css"
import Button from 'react-bootstrap/Button';
import Card from 'react-bootstrap/Card';
import anh1 from '../../assets/images/anh1.png'
import anh2 from '../../assets/images/anh2.png'
import anh3 from '../../assets/images/anh3.png'
import anh4 from '../../assets/images/anh4.png'
import anh5 from '../../assets/images/anh5.png'
import anh6 from '../../assets/images/anh6.png'
import Paging from '../paging/Paging';

const About = () => {
    return (
        <div>
        <div className='card_container'>
            <div className='test'>
             <Card style={{ width: '18rem' }}>
      <Card.Img variant="top" src={anh1} />
      <Card.Body>
        <Card.Title>Dép FUL</Card.Title>
        <Card.Text>
        Giày Sneaker Cao Su PU Mũi Tròn Thắt Dây Chéo Màu Trơn ...
        </Card.Text>
        <p className='price'><span className='money'>đ</span>250.000</p>
       
      </Card.Body>
    </Card>
        </div>

        <div className='test'>
    <Card style={{ width: '18rem' }}>
      <Card.Img variant="top" src={anh2} />
      <Card.Body>
        <Card.Title>Gấu vũ trụ</Card.Title>
        <Card.Text>
          Gấu vũ trụ 2m xinh xẻo ,gấu ôm ngủ ...
        </Card.Text>
        <p className='price'><span className='money'>đ</span>150.000</p>
      </Card.Body>
    </Card>
    </div>

    <div className='test'>
    <Card style={{ width: '18rem' }}>
      <Card.Img variant="top" src={anh3} />
      <Card.Body>
        <Card.Title>Gấu béo</Card.Title>
        <Card.Text>
          Bộ gấu mèo dài ,cosplay 3 màu ,mua 2 tặng 1 ...
        </Card.Text>
        <p className='price'><span className='money'>đ</span>160.000</p>
      </Card.Body>
    </Card>
    </div>

    <div className='test'>
    <Card style={{ width: '18rem' }}>
      <Card.Img variant="top" src={anh4} />
      <Card.Body>
        <Card.Title>Nước hoa R&T</Card.Title>
        <Card.Text>
          Đủ mùi hương, nước hoa nữ khuyến rũ ...
        </Card.Text>
        <p className='price'><span className='money'>đ</span>250.000</p>
      </Card.Body>
    </Card>
    </div>

    <div className='test'>
    <Card style={{ width: '18rem' }}>
      <Card.Img variant="top" src={anh5} />
      <Card.Body>
        <Card.Title>Socola kem cheese</Card.Title>
        <Card.Text>
          Ngon mát bất tận từ xứ xở hoa anh đào ...
        </Card.Text>
        <p className='price'><span className='money'>đ</span>22.000</p>
      </Card.Body>
    </Card>
    </div>

    <div className='test'>
    <Card style={{ width: '18rem' }}>
      <Card.Img variant="top" src={anh6} />
      <Card.Body>
        <Card.Title>Áo phao</Card.Title>
        <Card.Text>
         Dày dặn ,trẻ trung cho cả nam và nữ ...
        </Card.Text>
        <p className='price'><span className='money'>đ</span>570.000</p>
      </Card.Body>
    </Card>
    </div>

        </div>

        <Paging/>

        </div>
    )  
}

export default About