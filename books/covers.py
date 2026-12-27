"""Draw the series jackets from exact coordinates and curves. No raster assets."""
import json
import math as m
import random
from html import escape
from math import pi, sin, cos, exp, sqrt, tanh, floor
from pathlib import Path

HERE = Path(__file__).resolve().parent
SHAPES = json.loads((HERE/'harbor.json').read_text(encoding='utf8'))
DATA = json.loads((HERE/'subjects.json').read_text(encoding='utf8'))
TAU = 2*pi
INK = '#193945'
SEA = '#167870'
AQUA = '#85C9BD'
LIGHT = '#DDEDE9'
BLUE = '#245D88'
AZURE = '#A6CAE1'
SAND = '#F0BE6B'
CORAL = '#D0623A'
RUST = '#A34223'
PLUM = '#79487E'
WHITE = '#FAF9F4'
NONE = 'none'


def fmt(x):
    return f'{x:.2f}'.rstrip('0').rstrip('.')


def polar(r, angle, x=0, y=0):
    return x+r*cos(angle),y+r*sin(angle)


def points(n, start=0, stop=TAU):
    for i in range(n+1):
        yield start+(stop-start)*i/n


def vertices(n,r,x=0,y=0,t=-pi/2):
    return [polar(r,t+i*TAU/n,x,y) for i in range(n)]


def lerp(a,b,q):
    return tuple(p+(k-p)*q for p,k in zip(a,b))


class Drawing:
    def __init__(self):
        self.parts = []

    def path(self,d,c=INK,t=2,fill=NONE,o=1):
        self.parts.append(f'<path d="{d}" fill="{fill}" stroke="{c}" stroke-width="{fmt(t)}" opacity="{fmt(o)}"/>')

    def line(self,pts,c=INK,t=2,fill=NONE,o=1,close=False):
        d = 'M'+' '.join(f'{fmt(x)},{fmt(y)}' for x,y in pts)
        self.path(d+('Z' if close else ''),c,t,fill,o)

    def curve(self,fun,c=INK,t=2,lo=0,hi=TAU,n=120,o=1):
        self.line((fun(x) for x in points(n,lo,hi)),c,t,o=o)

    def dot(self,x,y,r,fill=SEA,c=NONE,t=1.7,o=1):
        self.parts.append(f'<circle cx="{fmt(x)}" cy="{fmt(y)}" r="{fmt(r)}" fill="{fill}" stroke="{c}" stroke-width="{fmt(t)}" opacity="{fmt(o)}"/>')

    def box(self,x,y,w,h,fill=NONE,c=INK,t=1.5):
        self.parts.append(f'<rect x="{fmt(x)}" y="{fmt(y)}" width="{fmt(w)}" height="{fmt(h)}" fill="{fill}" stroke="{c}" stroke-width="{fmt(t)}"/>')

    def shape(self,name,x,y,scale=1,angle=0):
        self.parts.append(f'<g transform="translate({x} {y}) rotate({angle}) scale({scale}) translate(-30 -30)" stroke="{INK}" stroke-width="2.15">{SHAPES[name]}</g>')

    def label(self,x,y,s,c=INK,size=20):
        self.parts.append(f'<text font-family="DM Sans 9pt" text-anchor="middle" fill="{c}" x="{fmt(x)}" y="{fmt(y+size*.35)}" font-size="{size}">{escape(str(s))}</text>')

    def save(self):
        return '<svg xmlns="http://www.w3.org/2000/svg" viewBox="-225 -150 450 300" stroke-linecap="round" stroke-linejoin="round">'+''.join(self.parts)+'</svg>'


def cover(k):
    svg=Drawing()
    line, dot, path, curve, box, shape, label = svg.line, svg.dot, svg.path, svg.curve, svg.box, svg.shape, svg.label

    def axes(x=0,y=0,half=185,high=117):
        line([(x-half,y),(x+half,y)],INK,1.2)
        line([(x,y-high),(x,y+high)],INK,1.2)

    def fan(fun,c,n=16,lo=0,hi=TAU,steps=96):
        for i in range(n):
            u=i/(n-1)
            curve(lambda x:fun(x,u),c,1.2,lo,hi,steps,.46+.52*u)

    def ring(v,c=INK,t=2):
        line(v,c,t,close=True)

    def dots(v,r=5,fill=CORAL):
        for x,y in v:
            dot(x,y,r,fill)

    def arrow(a,b,c=INK,t=2):
        line((a,b),c,t)
        theta=m.atan2(a[1]-b[1],a[0]-b[0])
        line([polar(12,theta-.49,*b),b,polar(12,theta+.49,*b)],c,t,c,close=True)

    def lattice(nx,ny,x0,y0,step=30,color=AZURE):
        for i in range(nx+1):
            line([(x0+step*i,y0),(x0+step*i,y0+step*ny)],color,1.1)
        for i in range(ny+1):
            line([(x0,y0+step*i),(x0+step*nx,y0+step*i)],color,1.1)

    if k=='counting':
        for y in (-90,7,100):
            for h in range(3):
                curve(lambda x:(x,y+5*h+3*sin(x/14)),AQUA,1,-201,201,95)
        for x,y,s in [(-42,-117,.9), (50,-117,.9), (-122,-29,1.28),(0,-29,1.28),(122,-29,1.28),(-64,55,1.53),(64,55,1.53)]:
            shape('boat',x,y,s)
    elif k=='comparing-amounts':
        for i in range(5):
            x=76*(i-2)
            shape('cup',x,-65,1.18)
            if i<4:
                line([(x,-14),(x,20)],SEA,2.2)
                shape('spoon',x,70,1.25)
    elif k=='zero':
        for i in range(13):
            t=TAU*i/13
            shape('leaf',*polar(108,t),.85,55+t*180/pi)
        label(0,-2,0,INK,96)
    elif k=='patterns':
        for j in range(4):
            for i in range(7):
                shape(('shell','fish','star')[(j+i)%3],(i-3)*57,(j-1.5)*61,.86,0 if i%2 else -6)
    elif k=='shapes':
        box(-115,-18,162,130,AZURE,INK,2.2)
        line([(-147,-18),(-34,-130),(78,-18)],INK,2.2,CORAL,close=True)
        box(-90,40,47,72,SAND,INK,2)
        box(-19,10,45,45,WHITE,INK,2)
        line([(-19,32),(26,32)])
        line([(3,10),(3,55)])
        dot(120,-52,42,SAND,INK,2)
        shape('cat',105,78,1.36)
        line([(-176,113),(181,113)],SEA,2)
    elif k=='measurement':
        for i in range(6):
            shape('shell',-160+i*64,-32,1.06)
        box(-192,23,384,51,SAND,INK,2)
        for i in range(25):
            x=-192+16*i
            line([(x,24),(x,24+(21 if i%4==0 else 10))],INK,1.4)
        for i in range(1,6):
            label(-192+64*i,58,i,INK,15)
    elif k=='number-line':
        line([(-200,43),(200,43)])
        for i in range(9):
            x=-188+47*i
            line([(x,35),(x,51)])
            label(x,78,i,INK,21)
        for a,b in [(-188,-47),(-47,94),(94,188)]:
            path(f'M{a} 42 Q{(a+b)/2} {-132 if b<100 else -65} {b} 42',SEA,3)
            dot(a,43,6,CORAL)
        shape('bird',188,5,1.24)
    elif k=='sorting-data':
        for i,n in enumerate((2,4,1,3)):
            for j in range(n):
                shape(('shell','leaf','apple','fish')[i],96*(i-1.5),82-j*58,.89)
        line([(-192,118),(192,118)])
    elif k=='addition':
        for i in range(10):
            x=69*((i%5)-2)
            y=70*(i//5-.5)
            box(x-34.5,y-35,69,70,WHITE,INK)
            if i<8:
                dot(x,y,21,SEA if i<5 else SAND,INK,1.8)
    elif k=='subtraction':
        for i in range(12):
            x=65*(i%6-2.5)
            y=74*(i//6-.5)
            dot(x,y,24,SEA if i<7 else WHITE,SEA,2)
            if i>6:line([(x-22,y+22),(x+22,y-22)],CORAL,3)
    elif k=='multiplication':
        for i in range(6):
            for j in range(4):
                shape('star',60*(i-2.5),60*(j-1.5),.87)
    elif k=='division':
        for j in range(3):
            dot(133*(j-1),0,59,LIGHT,SEA)
            dots(vertices(5,34,133*(j-1),0),12,CORAL)
    elif k=='fractions':
        for i in range(8):
            a,b=TAU*i/8,TAU*(i+1)/8
            shift=polar(13 if i<3 else 0,(a+b)/2)
            line([shift]+[polar(116,t,*shift) for t in points(16,a,b)],INK,1.7,SAND if i<3 else LIGHT,close=True)
    elif k=='decimals':
        for j in range(10):
            for i in range(10):
                c=SEA if i<3 else (SAND if i==3 and j<7 else WHITE)
                box(24*i-120,24*j-120,24,24,c,INK,.95)
    elif k=='ratios':
        for i in range(3):
            for j in range(5):
                dot((j-2)*65,(i-1)*65,22,CORAL if j<2 else SEA)
    elif k=='percentages':
        for i in range(100):
            a=TAU*i/100-pi/2
            line([polar(83,a),polar(124 if i%10 else 134,a)],SEA if i<64 else SAND,3)
        label(0,0,'64%',INK,45)
    elif k=='powers':
        for j,n in enumerate((1,2,4,8,16)):
            xs=[(i-(n-1)/2)*360/n for i in range(n)]
            y=-115+58*j
            if j<4:
                for x in xs:
                    for sign in (-1,1):line([(x,y),(x+sign*90/n,y+58)],BLUE,1.6)
            dots([(x,y) for x in xs],6,SEA if j<4 else CORAL)
    elif k=='natural-numbers':
        for j in range(9):
            for i in range(j+1):
                dot(31*(i-j/2),28*j-111,10.7,(SEA,AQUA,BLUE)[j%3])
    elif k=='integers':
        line([(-205,0),(205,0)])
        for i in range(-5,6):
            x=38*i
            line([(x,-8),(x,8)])
            label(x,26,str(i),RUST if i<0 else BLUE,15)
        for i in range(1,6):
            curve(lambda t:(38*i*cos(t),-22*i*sin(t)),SEA,1.7,0,pi)
    elif k=='primes':
        # Mark multiples in a ten-by-ten array, with two and all later primes in teal.
        for n in range(1,101):
            x=27*((n-1)%10-4.5)
            y=27*((n-1)//10-4.5)
            prime=n>1 and all(n%d for d in range(2,int(sqrt(n))+1))
            dot(x,y,12 if prime else 11,SEA if prime else LIGHT)
            label(x,y,n,WHITE if prime else INK,11)
    elif k=='modular-arithmetic':
        v=vertices(13,117)
        ring([v[5*i%13] for i in range(13)],BLUE,2.12)
        dots(v,5.8,CORAL)
    elif k=='number-theory':
        # Divisor lattice of 2^3 * 3^2 * 5.
        def pt(i,j,l):return (65*i-46*j+97*l-100,-34*i-47*j-36*l+115)
        for l in range(2):
            for j in range(3):
                for i in range(4):
                    a=pt(i,j,l)
                    if i<3:line([a,pt(i+1,j,l)],BLUE,2)
                    if j<2:line([a,pt(i,j+1,l)],SEA,2)
                    if l<1:line([a,pt(i,j,l+1)],CORAL,2)
        dots([pt(i,j,l) for i in range(4) for j in range(3) for l in range(2)],6,INK)
    elif k=='algebraic-number-theory':
        for i in range(-8,9):
            for j in range(-5,6):
                c=(i-2*j)%5==0
                dot(i*23,j*23,6 if c else 2.6,SEA if c else AZURE)
        line([(0,0),(46,23),(23,69),(-23,46)],RUST,2,close=True)
    elif k=='riemann-hypothesis':
        # First zeros above the real line, scaled for the jacket.
        for x in (-94,94):
            line([(x,-130),(x,130)],AZURE)
        line([(0,-130),(0,130)],SEA,2)
        line([(-145,120),(145,120)],INK,1.1)
        for x in (-94,94):
            label(x,134,0 if x<0 else 1,INK,14)
        label(0,134,'½',INK,15)
        for t in [14.134725,21.022040,25.010858,30.424876,32.935062,37.586178,40.918719,43.327073,48.005151,49.773832]:
            dot(0,120-4.87*t,4.1,CORAL)
    elif k=='equations':
        line([(-172,-52),(172,-52)],INK,4)
        line([(-36,113),(0,-48),(36,113)],INK,2,AQUA,close=True)
        dot(0,-52,11,SAND,INK)
        for x in (-126,126):
            line([(x-76,66),(x,-52),(x+76,66)],INK,1.6)
            line([(x-76,66),(x+76,66)],INK,4)
        box(-172,3,60,61,SEA)
        label(-142,32,'x',WHITE,30)
        dot(-88,47,17,SAND,INK)
        for x in (88,126,164):
            dot(x,47,17,SAND,INK)
    elif k=='functions':
        axes()
        fan(lambda x,u:(x,90*sin(x/47+u*2)*cos(x/136)),BLUE,16,-185,185)
        for x in (-130,-45,90,166):
            dot(x,90*sin(x/47+2)*cos(x/136),5,CORAL)
    elif k=='polynomials':
        axes()
        fan(lambda x,u:(157*x,-101*(x*x*x-1.03*x)+62*(u-.5)*(x*x-.57)),PLUM,23,-1.19,1.19)
    elif k=='logarithms':
        line([(-192,69),(197,69)],INK,1.2)
        line([(-151,-128),(-151,137)],INK,1.2)
        for i in range(12):
            h=24+4.8*i
            curve(lambda t:(334*t-151,-h*m.log(10*t)+69),SEA,1.55,.045,1,82)
        dot(-117.6,69,6,CORAL)
    elif k=='linear-algebra':
        for i in range(-4,5):
            for a,b in [((i,-4),(i,4)),((-4,i),(4,i))]:
                line([(x*29+y*13, y*22-x*8) for x,y in (a,b)],SEA,1.4)
        arrow((0,0),(116,-32),RUST,3)
        arrow((0,0),(52,88),BLUE,3)
    elif k=='group-theory':
        for j in range(12):
            angle=j*pi/24
            ring(vertices(4,119,t=angle),CORAL if not j else BLUE,2 if not j else 1.3)
        dots(vertices(4,119,t=0),5.5,CORAL)
    elif k=='rings':
        for i in range(-7,8):
            for j in range(-5,6):
                v=(i*25,j*25)
                if (i*i+j*j)%4==0:dot(*v,6,SEA)
                elif (i+j)%2==0:dot(*v,4,CORAL)
                else:dot(*v,2.5,AZURE)
        dot(0,0,100,NONE,INK,1.3)
    elif k=='fields':
        # Addition on the seven residue classes.
        for i in range(7):
            for j in range(7):
                n=(i+j)%7
                palette=(LIGHT,AQUA,SEA,BLUE,PLUM,RUST,SAND)
                x,y=(i-3)*36,(j-3)*36
                box(x-17,y-17,34,34,palette[n],NONE)
                label(x,y,n,WHITE if 2<=n<=5 else INK,16)
    elif k=='category-theory':
        def square(x,y):
            return [(x-90,y-73),(x+90,y-73),(x+90,y+73),(x-90,y+73)]
        a=square(-50,33)
        b=square(50,-33)
        for row,col in ((a,SEA),(b,BLUE)):
            for i,j in ((0,1),(0,3),(3,2),(1,2)):
                arrow(row[i],lerp(row[i],row[j],.91),col,2.3)
        for x,y in zip(a,b):arrow(x,lerp(x,y,.87),CORAL,1.9)
        dots(a,8,SEA)
        dots(b,8,BLUE)
    elif k=='euclidean-geometry':
        for i in range(6):
            dot(*polar(62,i*pi/3),62,NONE,SEA,1.6)
        dot(0,0,62,NONE,INK)
        ring(vertices(6,62,t=0),CORAL)
    elif k=='triangles':
        v=[(-181,103),(158,103),(-58,-121)]
        ring(v,INK,2.7)
        for i in range(3):
            a,b,c=v[i],v[(i+1)%3],v[(i+2)%3]
            mid=lerp(b,c,.5)
            line([a,mid],SEA,1.8)
            dot(*mid,4.5,CORAL)
        dot(*lerp(a,mid,2/3),6,RUST)
    elif k=='pythagorean-theorem':
        v=[(-119,-119),(-17,-119),(119,-17),(17,119),(-119,17)]
        box(-119,-119,238,238,WHITE,INK,2)
        ring(v[1:],SEA,2)
        line(v[1:],INK,2,AQUA,close=True)
        for x,y in v[1:]:dot(x,y,4.3,RUST)
    elif k=='circles':
        for t in points(25,0,TAU*25/26):
            dot(*polar(63,t),63,NONE,SEA,1.22)
        dot(0,0,126,NONE,INK,2)
        dot(0,0,4.5,CORAL)
    elif k=='coordinates':
        lattice(14,10,-175,-125,25)
        axes(0,0,187,134)
        v=[(-125,75),(75,-100),(150,50)]
        line(v,BLUE,2.6,close=True)
        dots(v,6,CORAL)
    elif k=='trigonometry':
        dot(-121,0,72,NONE,SEA,2)
        line([(-202,0),(204,0)],INK,1.3)
        a=-.94
        p=polar(72,a,-121,0)
        line([(-121,0),p,(p[0],0)],CORAL,2.4)
        q=(-20-35*a,p[1])
        line([p,q],RUST,1.2)
        curve(lambda t:(-20+35*t,-72*sin(t)),SEA,3)
        dots([p,q],5,CORAL)
    elif k=='curves':
        fan(lambda t,u:polar(70+48*cos(5*t+u*2.2),t),RUST,24,steps=220)
    elif k=='differential-geometry':
        def saddle(x,y):return 96*x+66*y,36*(x-y)+58*x*y
        fan(lambda u,t:saddle(u,2*t-1),SEA,19,-1,1,20)
        fan(lambda u,t:saddle(2*t-1,u),BLUE,19,-1,1,20)
    elif k=='algebraic-geometry':
        for n in range(-7,8):
            for sign in (-1,1):
                run=[]
                for x in points(330,-1.8,1.84):
                    y2=x**3-x+n*.11
                    if y2>=0:
                        run.append((x*88,sign*sqrt(y2)*55))
                    elif run:
                        line(run,SEA if n>=0 else CORAL,1.5)
                        run=[]
                if run:line(run,SEA if n>=0 else CORAL,1.5)
    elif k=='sequences':
        line([(-187,0),(192,0)],INK,1.3)
        v=[(-180+8*i,125*(-1)**i*exp(-i*.084)) for i in range(46)]
        line(v,AZURE,1.5)
        dots(v,3.4,SEA)
    elif k=='calculus':
        axes(-164,98,38,44)
        for i in range(13):
            x=-164+25*i
            h=196-132*((x+15)/185)**2
            box(x,98-h,25,h,LIGHT,SEA)
        curve(lambda x:(x,-98+132*((x+15)/185)**2),RUST,3.6,-164,161)
        line([(-164,98),(177,98)],INK)
    elif k=='real-analysis':
        axes()
        for a in range(1,16):
            curve(lambda t:(t,111-202*(abs(t)/179)**a),BLUE,1.43,-179,179,168)
        dots([(-179,-91),(179,-91)],5,CORAL)
    elif k=='series':
        x,y,w,h=-124,-124,248,248
        for i in range(14):
            if i%2==0:w/=2
            else:h/=2
            box(x,y,w,h,[SEA,SAND,BLUE,AQUA,CORAL][i%5],WHITE,2)
            if i%2==0:x+=w
            else:y+=h
    elif k=='fourier-analysis':
        for i in range(19):
            u=i/18
            curve(lambda t:(154*t+71*(u-.5),82*(u-.5)+(70*sin(6*t-3*u)+24*sin(13*t+2*u)+13*sin(20*t-3*u))*cos(pi*t/2)),BLUE,1.43,-1,1,178)
    elif k=='complex-analysis':
        for i in range(1,16):
            r=1.025+.099*i
            curve(lambda a:(62*(r+.94/r)*cos(a),62*(r-.94/r)*sin(a)),SEA,1.28)
        for a in points(25,0,TAU*25/26):
            curve(lambda r:(62*(r+.94/r)*cos(a),62*(r-.94/r)*sin(a)),BLUE,1.12,1.025,2.51,66)
    elif k=='measure-theory':
        for j in range(12):
            y=108-j*18
            l=-167+4*j
            w=337-j*j*2.45
            box(l+(337-w)*.35,y-18,w,18,LIGHT if j%2 else AQUA,SEA,1.2)
        line([(-185,108),(185,108)])
    elif k=='functional-analysis':
        for i in range(19):
            a=TAU*i/19
            curve(lambda t:(178*t,97*(cos(a)*sin(pi*t)+.64*sin(a)*sin(2*pi*t))),SEA,1.32,-1,1,132)
    elif k=='differential-equations':
        for i in range(-9,10):
            for j in range(-6,7):
                a=m.atan(-.125*j)
                line([polar(-7,a,20*i,20*j),polar(7,a,20*i,20*j)],SEA,1.55)
        for q in (-120,-60,0,60,120):
            curve(lambda t:(20*t,q*exp(-.125*(t+9))),CORAL,2,-9,9,68)
    elif k=='heat-equation':
        for i in range(15):
            s=17+5.1*i
            curve(lambda x:(x,120-13.1*i-2860/s*exp(-.5*(x/s)**2)),RUST,1.8,-183,183,145)
    elif k=='waves':
        fan(lambda t,u:(181*t,102*(1-2*u)*sin(3*pi*t)),BLUE,17,-1,1,201)
        for i in range(-3,4):dot(181*i/3,0,4.6,CORAL)
    elif k=='dynamical-systems':
        # Runge–Kutta integration of a Lorenz trajectory in the x,z projection.
        def lorenz(p):
            x,y,z=p
            return 10*(y-x),x*(28-z)-y,x*y-8*z/3
        def step(p,v,h):
            return tuple(a+h*b for a,b in zip(p,v))
        p=(.03,.01,19)
        v=[]
        for i in range(3010):
            a=lorenz(p)
            b=lorenz(step(p,a,.005))
            c=lorenz(step(p,b,.005))
            d=lorenz(step(p,c,.01))
            p=step(p,[sum((x,2*y,2*z,w))/6 for x,y,z,w in zip(a,b,c,d)],.01)
            if i>40:v.append((p[0]*8.8,131-p[2]*5.5))
        line(v,SEA,.95)
    elif k=='fractals':
        def sier(a,b,c,n):
            if n==0:
                line([a,b,c],SEA,.6,SEA,close=True)
            else:
                for x,y,z in ((a,b,c),(b,c,a),(c,a,b)):
                    sier(x,lerp(x,y,.5),lerp(x,z,.5),n-1)
        sier((-148,127),(148,127),(0,-129),5)
    elif k=='calculus-of-variations':
        for i in range(-7,8):
            curve(lambda t:(336*t-168,176*t-88+10*i*sin(pi*t)),SEA if i else CORAL,1.3 if i else 3,0,1)
        dots([(-168,-88),(168,88)],6,RUST)
    elif k=='combinatorics':
        # Binomial coefficients modulo two through row 15.
        for n in range(16):
            for i in range(n+1):
                dot(19*(i-n/2),16.45*(n-7.5),6 if m.comb(n,i)%2 else 3,SEA if m.comb(n,i)%2 else SAND)
    elif k=='graph-theory':
        v,w=vertices(5,123),vertices(5,53)
        ring(v,BLUE,2)
        ring([w[2*i%5] for i in range(5)],SEA,2)
        for a,b in zip(v,w):
            line([a,b],INK,2)
        dots(v+w,8,CORAL)
    elif k=='symmetry':
        for i in range(10):
            a=TAU*i/10
            v=[polar(16,a),polar(80,a-.29),polar(128,a),polar(80,a+.29)]
            line(v,INK,1.8,SAND if i%2 else AQUA,close=True)
            line([v[0],v[2]],INK,1.25)
    elif k=='order-theory':
        for x in range(5):
            for y in range(4):
                a=((x-y-.5)*46,(x+y-3.5)*32)
                if x<4:line([a,(a[0]+46,a[1]+32)],SEA,2)
                if y<3:line([a,(a[0]-46,a[1]+32)],BLUE,2)
        for x in range(5):
            for y in range(4):
                dot((x-y-.5)*46,(x+y-3.5)*32,6.8,CORAL)
    elif k=='discrete-geometry':
        for j in range(-3,4):
            for i in range(-5,6):
                if abs(i+j*.5)<=4.5:
                    dot(39*(i+j*.5),39*j*sqrt(3)/2,19.5,SAND if i==j==0 else LIGHT,SEA,1.2)
    elif k=='algorithms':
        v=[(-181+52*i,0) for i in range(8)]
        for j in range(4):
            for x,y in v:
                dot(x,y+108-68*j,7,SEA)
            if j==3:break
            u=[lerp(v[i],v[i+1],.5) for i in range(0,len(v),2)]
            for i,(x,y) in enumerate(v):
                arrow((x,y+99-68*j),(u[i//2][0],51-68*j),BLUE,1.7)
            v=u
        dot(1,-96,10,CORAL)
    elif k=='probability':
        # Galton board
        for j in range(9):
            dots([((i-j/2)*36,25*j-112) for i in range(j+1)],4.8,SEA)
        x=0
        v=[(0,-135)]
        for i,d in enumerate([1,-1,-1,1,1,-1,1,1,-1]):
            v.append((x+d*12,-112+25*i))
            x+=18*d
        v.append((x,122))
        line(v,CORAL,2.5)
        dot(*v[-1],10,SAND,INK)
    elif k=='distributions':
        for i in range(12):
            s=31+5*i
            curve(lambda x:(x,87-6500/s*exp(-.5*(x/s)**2)),BLUE,1.5,-192,192)
        line([(-202,87),(202,87)],INK)
    elif k=='random-walks':
        rnd=random.Random(93)
        for j in range(16):
            y=0
            v=[(-185,0)]
            for i in range(90):
                y+=rnd.choice((-4.2,4.2))
                v.append((4.1*i-181,y))
            line(v,CORAL if j==15 else BLUE,2.7 if j==15 else 1.2,o=.95 if j==15 else .57)
    elif k=='limit-theorems':
        for i in range(21):
            h=193*m.comb(20,i)/m.comb(20,10)
            box(18*(i-10)-9,89-h,18,h,LIGHT,SEA)
        curve(lambda x:(x,89-195*exp(-.5*(x/40.25)**2)),RUST,2.85,-178,178)
    elif k=='statistics':
        heights=[33,76,143,153,197,102,77,52]
        for i,h in enumerate(heights):
            box(-175+45*i,98-h,35,h,AQUA,INK,1.4)
        line([(-196,98-sum(heights)/len(heights)),(196,98-sum(heights)/len(heights))],RUST,3.1)
    elif k=='inference':
        line([(0,-129),(0,129)],CORAL,2)
        for i,x in enumerate([-31,16,-14,24,92,-39,42,-10,33,1,-42,17,-20]):
            y=18*(i-6)
            c=SEA if abs(x)<70 else RUST
            line([(x-73,y),(x+73,y)],c,2.4)
            dot(x,y,5,c)
    elif k=='regression':
        rnd=random.Random(902)
        v=[(-171+12*i,(-171+12*i)*(-.43)+rnd.randint(-42,39)) for i in range(29)]
        avg=sum(y for x,y in v)/len(v)
        a=sum((x+3)*(y-avg) for x,y in v)/sum((x+3)**2 for x,y in v)
        for x,y in v:
            line([(x,y),(x,avg+a*(x+3))],AZURE,1.4)
        line([(x,avg+a*(x+3)) for x in (-186,186)],SEA,2.6)
        dots(v,4.8,CORAL)
    elif k in ('topology','manifolds','surfaces'):
        for a in points(38,0,TAU*37/38):
            if k=='topology':
                curve(lambda t:((116+48*cos(t))*cos(a),.65*(116+48*cos(t))*sin(a)+32*sin(t)),SEA,1.3)
            elif k=='manifolds':
                curve(lambda t:(116*sin(t)*cos(a),112*cos(t)+34*sin(t)*sin(a)),BLUE,1,0,pi,72)
            else:
                curve(lambda t:((117+36*cos(a/2)*t)*cos(a),81*sin(a)+46*sin(a/2)*t),SEA,1.65,-1,1,2)
        if k=='surfaces':
            curve(lambda t:((117+36*cos(t/2))*cos(t),81*sin(t)+46*sin(t/2)),RUST,2.7,0,4*pi,222)
        elif k=='manifolds':
            for a in points(14,0,pi):
                curve(lambda t:(116*sin(a)*cos(t),112*cos(a)+34*sin(a)*sin(t)),SEA,1.1)
    elif k=='knots':
        def knot(t):return (50*(sin(t)+2*sin(2*t)),44*(cos(t)-2*cos(2*t)))
        curve(knot,BLUE,9,n=420)
        for j in range(3):
            a=j*TAU/3
            curve(knot,WHITE,17,a-pi/3+.08,a-.08,80)
            curve(knot,BLUE,9,a-pi/3+.04,a-.04,80)
    elif k=='algebraic-topology':
        lattice_pts=[(i*68+j*34-170,59*j-88.5) for j in range(4) for i in range(5)]
        for i,a in enumerate(lattice_pts):
            for b in lattice_pts[i+1:]:
                if m.dist(a,b)<70:
                    line([a,b],SEA,1.7)
        tri=[lattice_pts[i] for i in (7,11,12)]
        ring(tri,CORAL,5)
        dots(lattice_pts,5,INK)
    elif k=='logic':
        for y0 in (-87,0,87):
            for x0 in (-129,0,129):
                dot(x0-21,y0,34,LIGHT,SEA,1.45)
                dot(x0+21,y0,34,NONE,SEA,1.45)
                pos=(x0 + (21 if y0==87 else -21 if y0==-87 else 0),y0)
                if x0==0 or (x0<0 and y0<=0) or (x0>0 and y0>=0):dot(*pos,6,RUST)
    elif k=='set-theory':
        for x,y,c in [(-58,28,RUST),(58,28,SEA),(0,-48,BLUE)]:
            dot(x,y,81,c,NONE,o=.21)
            dot(x,y,81,NONE,c)
        dots([(0,8),(-56,-22),(56,-22),(-104,61),(104,61),(0,-94),(0,67)],5,INK)
    elif k=='proof':
        for i in range(3):
            n=4+i
            for j in range(n):
                for z in range(n):
                    dot(-127+i*125+(z-(n-1)/2)*17,(j-(n-1)/2)*17,6.6,(SAND,SEA,BLUE)[i])
    elif k=='induction':
        for i in range(9):
            angle=.86*(1-i/8)**2
            x=-178+42*i
            u,v=18*cos(angle),18*sin(angle)
            s,t=112*sin(angle),-112*cos(angle)
            line([(x,63),(x+u,63+v),(x+s+u,63+t+v),(x+s,63+t)],INK,1.6,CORAL if i<3 else AQUA,close=True)
        line([(-203,74),(210,74)],INK,1.9)
    elif k=='infinity':
        for i in range(20):
            curve(lambda t:(167*cos(t),81*sin(2*t)*(1-.041*i)),BLUE,1.2,n=186)
    elif k=='foundations':
        for i in range(6):
            u=170-i*25
            v=121-i*18
            box(-u,-v,2*u,2*v,NONE,SEA if i%2==0 else BLUE,2.1)
            dot(-u+12,-v+9,4,RUST)
    elif k=='numerical-analysis':
        curve(lambda t:(t,.0048*t*t-65),BLUE,2.8,-182,182)
        line([(-199,36),(199,36)],INK,1.2)
        for x in (44,78,121):
            y=.0048*x*x-65
            line([(x-71,y-71*.0096*x),(x+66,y+66*.0096*x)],RUST,1.82)
            dot(x,y,4,SEA)
    elif k=='optimization':
        for i in range(1,13):
            curve(lambda t:(i*(12*cos(t)+5.2*sin(t)),i*(4*cos(t)-6*sin(t))),SEA,1.38)
        v=[(-163,-57),(-95,45), (52,42),(55,-17), (17,-24),(-2,2),(0,0)]
        line(v,CORAL,2.8)
        dots(v[:-1],4.5,RUST)
    elif k=='game-theory':
        def tree(x,y,w,depth):
            if depth>0:
                for dx in (-w,w):
                    line([(x,y),(x+dx,y+56)],INK,1.52)
                    tree(x+dx,y+56,w/2,depth-1)
            dot(x,y,6 if depth==0 else 9,SAND if depth==0 else BLUE if depth%2 else CORAL)
        tree(0,-112,93,4)
    elif k=='information-theory':
        for j in range(5):
            curve(lambda t:((t-.5)*341,26*j+61*(1-j*.07)*sin(TAU*3*t)*cos(TAU*t)-52),BLUE,1.5,0,1,200)
        for i in range(16):
            dot((i-7.5)*22,123,6,SEA if i%5 in (0,1,3) else NONE,INK)
    elif k=='mechanics':
        for a in range(9):
            u=.35+.068*a
            curve(lambda t:(-155+307*sin(2*u)*t,84-694*sin(u)**2*t*(1-t)),RUST if a==6 else SEA,2,0,1,68)
        line([(-182,84),(182,84)])
        dot(-155,84,7,INK)
    elif k=='mathematical-physics':
        for j in range(-8,9):
            for s in (-1,1):
                curve(lambda x:(163*x,73*j/8+s*48*cos(3*x+j/4)*exp(-2*x*x)),BLUE if s<0 else RUST,1.23,-1,1)
    elif k=='modeling':
        for i,r in enumerate([.035,.05,.08]):
            curve(lambda t:(t,103-206/(1+exp(-r*t))),[SEA,BLUE,RUST][i],2.22,-178,178)
        for x,y in [(-156,101),(-109,92),(-68,89),(-23,57),(11,-18),(53,-91),(70,-86),(121,-105)]:
            dot(x,y,5,INK)
    elif k=='vectors':
        lattice(12,8,-180,-120)
        a,b,c,d=(-150,90),(60,30),(150,-90),(-60,-30)
        arrow(a,b,SEA,3.2)
        arrow(b,c,RUST,3.2)
        line([a,d,c],BLUE,1.3)
        arrow(a,c,BLUE,3.2)
    else:
        raise ValueError(k)
    return svg.save()


def draw(directory):
    directory.mkdir(parents=True,exist_ok=True)
    for slug in DATA:
        (directory/(slug+'.svg')).write_text(cover(slug),encoding='utf8')


if __name__=='__main__':
    draw(HERE.parent/'.venv/jackets')
