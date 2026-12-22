import bg from './bg.jpg'
import Image from 'next/image';

export default function Home() {
  return (
    <>
      <Image src={'https://www.google.com/imgres?q=christmas%20theme%20background%20gamified%20pixel&imgurl=https%3A%2F%2Fimg.magnific.com%2Fpremium-vector%2Fchristmas-winter-pixel-snow-vector_53876-1076534.jpg%3Fsemt%3Dais_hybrid%26w%3D740%26q%3D80&imgrefurl=https%3A%2F%2Fwww.magnific.com%2Ffree-photos-vectors%2Fchristmas-pixel-art-background&docid=jrtvhte-LNwbXM&tbnid=GXct9y7DjPqXuM&vet=12ahUKEwj3v_y6w-aYAxVfRmwGHdX4GCoQnPAOegQIKBAA..i&w=740&h=493&hcb=2&ved=2ahUKEwj3v_y6w-aYAxVfRmwGHdX4GCoQnPAOegQIKBAA'} alt="Background" fill preload className="object-cover" />
    </>
  );
}
