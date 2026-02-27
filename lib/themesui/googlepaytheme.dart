
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class GooglePay extends StatefulWidget {
  final VoidCallback toggleTheme;
  const GooglePay({required this.toggleTheme,super.key});

  @override
  State<GooglePay> createState() => _GooglePayState();
}

class _GooglePayState extends State<GooglePay> {
  @override
  Widget build(BuildContext context) {
    var mediawidth = MediaQuery.of(context).size.width;
    var mediaheight = MediaQuery.of(context).size.height;
    return Scaffold(
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Column(
          children: [
            Stack(
              children: [
                Container(
                  width: mediawidth,
                  height: 250,
                  color: Colors.grey,
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 18),
                        child: Row(
                          children: [
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.only(
                                  left: 20,
                                  right: 20,
                                ),
                                child: Container(
                                  width: 20,
                                  height: 45,
                                  child: TextFormField(
                                    decoration: InputDecoration(
                                      hintText: "Enter your name",
                                      hintStyle: TextStyle(color: Colors.white),
                                      prefixIcon: Icon(
                                        Icons.search,
                                        color: Colors.white,
                                      ),
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                      filled: true,
                                      fillColor: Colors.black,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            Row(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(right: 20),
                                  child: CircleAvatar(
                                    backgroundImage: NetworkImage("https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS8O4vRSiJHnlfdN_0JLbyQDyE1HfSDoCNNHQ&s"),
                                    radius: 18,
                                    backgroundColor: Colors.black,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      Row(
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(left: 80,top: 80),
                                child: Text("Flexible loans,",style: TextStyle(fontSize: 18),),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(left: 80),
                                child: Text("when you need it",style: TextStyle(fontSize: 18),),
                              ),
                            ],
                          ),
                          
                        ],
                      ),
                      Row(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 80,top: 10),
                            child: Text("Apply now",style: TextStyle(color: Colors.blue),),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 10,top: 10),
                            child: CircleAvatar(
                              radius: 13,
                              backgroundImage: NetworkImage("https://static.vecteezy.com/system/resources/thumbnails/014/637/982/small/straight-arrow-icon-black-thin-arrow-pointing-to-the-right-black-direction-pointer-illustration-vector.jpg"),
                            ),
                          )
                        ],
                      )
                    ],
                  ),
                ),
                 Positioned(
                   right: 0,
                   bottom: 20,
                   child: SizedBox(
                      width: 160,
                      height: 160,
                      child: Image.asset("asset/money.png", fit: BoxFit.cover),
                    ),
                 ),

              ],
            ),
            Container(
              width: mediawidth,
              height: 110,
              color: Colors.black,
              child: Padding(
                padding: const EdgeInsets.only(top: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Column(
                      children: [
                        Container(
                          width: 52,
                          height: 52,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: Colors.blue.shade500,
                          ),
                          child: Icon(Icons.qr_code_scanner, color: Colors.white),
                        ),
                        Text(
                          "Scan any\nQR code",
                          style: TextStyle(color: Colors.white, fontSize: 12),
                        ),
                      ],
                    ),
                    Column(
                      children: [
                        Container(
                          width: 52,
                          height: 52,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: Colors.blue.shade500,
                          ),
                          child: Icon(Icons.currency_rupee, color: Colors.white),
                        ),
                        Text(
                          "   Pay  \nanyone",
                          style: TextStyle(color: Colors.white, fontSize: 12),
                        ),
                      ],
                    ),

                    Column(
                      children: [
                        Container(
                          width: 52,
                          height: 52,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: Colors.blue.shade500,
                          ),
                          child: Icon(Icons.home_outlined, color: Colors.white),
                        ),
                        Text(
                          "Scan any\nQR code",
                          style: TextStyle(color: Colors.white, fontSize: 12),
                        ),
                      ],
                    ),

                    Column(
                      children: [
                        Container(
                          width: 52,
                          height: 52,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: Colors.blue.shade500,
                          ),
                          child: Icon(
                            Icons.mobile_screen_share,
                            color: Colors.white,
                          ),
                        ),
                        Text(
                          "   Pay  \nanyone",
                          style: TextStyle(color: Colors.white, fontSize: 12),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            Container(
              width: mediawidth,
              height: 60,
              color: Colors.black,
              child: Column(
                children: [
                  SizedBox(
                    height: 15,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Container(
                        width: 90,
                        height: 30,
                       decoration: BoxDecoration(borderRadius: BorderRadius.circular(20),color: Colors.grey),
                        child: Row(
                          children: [
                             Padding(
                               padding: const EdgeInsets.only(left: 10),
                               child: Text("Tap & pay",style: TextStyle(fontSize: 12,color: Colors.white),),
                             ),

                            Padding(
                              padding: const EdgeInsets.only(left: 3),
                              child: Icon(Icons.verified_outlined,size: 15,color: Colors.white,),
                            )
                          ],
                        ),
                      ),

                      Container(
                        width: 90,
                        height: 30,
                        decoration: BoxDecoration(borderRadius: BorderRadius.circular(20),color: Colors.grey),
                        child: Row(
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(left: 10),
                              child: Text("Tap & pay",style: TextStyle(fontSize: 12,color: Colors.white),),
                            ),

                            Padding(
                              padding: const EdgeInsets.only(left: 3),
                              child: Icon(Icons.verified_outlined,size: 15,color: Colors.white,),
                            )
                          ],
                        ),
                      ),
                      Container(
                        width: 90,
                        height: 30,
                        decoration: BoxDecoration(borderRadius: BorderRadius.circular(20),color: Colors.grey),
                        child: Row(
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(left: 10),
                              child: Text("Tap & pay",style: TextStyle(fontSize: 12,color: Colors.white),),
                            ),

                            Padding(
                              padding: const EdgeInsets.only(left: 3),
                              child: Icon(Icons.verified_outlined,size: 15,color: Colors.white,),
                            )
                          ],
                        ),
                      ),
                    ],
                  )
                ],
              ),
            ),

            Container(
              width: mediawidth,
              height: 210,
              color: Colors.black,
              child: Row(
                children: [
                  Column(
                    children: [
                       Padding(
                         padding: const EdgeInsets.only(right: 250),
                         child: Text("People",style: TextStyle(color: Colors.white,fontSize: 16),),
                       ),
                      SizedBox(
                        height: 15,
                      ),
                      Row(
                        children: [
                          SizedBox(
                            width: 65,
                          ),
                          Column(
                            children: [
                              CircleAvatar(
                                radius: 22,
                                backgroundColor: Colors.blue,
                                child: Text("M",style: TextStyle(color: Colors.white,fontSize: 25),),
                              ),
                              Text("vikash",style: TextStyle(color: Colors.white,fontSize: 12),)
                            ],
                          ),
                          SizedBox(
                            width: 65,
                          ),
                          Column(
                            children: [
                              CircleAvatar(
                                radius: 22,
                                backgroundImage: NetworkImage("https://t3.ftcdn.net/jpg/02/43/12/34/360_F_243123463_zTooub557xEWABDLk0jJklDyLSGl2jrr.jpg"),
                              ),
                              Text("vikash",style: TextStyle(color: Colors.white,fontSize: 12),)
                            ],
                          ),
                          SizedBox(
                            width: 65,
                          ),
                          Column(
                            children: [
                              CircleAvatar(
                                radius: 22,
                                backgroundImage: NetworkImage("https://t3.ftcdn.net/jpg/02/99/04/20/360_F_299042079_vGBD7wIlSeNl7vOevWHiL93G4koMM967.jpg"),
                              ),
                              Text("vikash",style: TextStyle(color: Colors.white,fontSize: 12),)
                            ],
                          ),
                          SizedBox(
                            width: 65,
                          ),
                          Column(
                            children: [
                              CircleAvatar(
                                radius: 22,
                                backgroundImage: NetworkImage("https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcToDGP9QQAeDs83c8iu2D5UPAUJzVNR7UbHvQ&s"),
                              ),
                              Text("vikash",style: TextStyle(color: Colors.white,fontSize: 12),)
                            ],
                          )

                        ],
                      ),
                      SizedBox(
                        height: 15,
                      ),
                      Row(
                        children: [
                          SizedBox(
                            width: 65,
                          ),
                          Column(
                            children: [
                              CircleAvatar(
                                backgroundColor: Colors.purple,
                                radius: 22,
                                child: Text("S",style: TextStyle(color: Colors.white,fontSize: 25),),
                              ),
                              Text("vikash",style: TextStyle(color: Colors.white,fontSize: 12),)
                            ],
                          ),
                          SizedBox(
                            width: 65,
                          ),
                          Column(
                            children: [
                              CircleAvatar(
                                backgroundColor: Colors.green,
                                radius: 22,
                                child: Text("V",style: TextStyle(color: Colors.white,fontSize: 23),),
                              ),
                              Text("vikash",style: TextStyle(color: Colors.white,fontSize: 12),)
                            ],
                          ),
                          SizedBox(
                            width: 65,
                          ),
                          Column(
                            children: [
                              CircleAvatar(
                                backgroundColor: Colors.pinkAccent,
                                radius: 22,
                                child: Text("R",style: TextStyle(color: Colors.white,fontSize: 23),),
                              ),
                              Text("vikash",style: TextStyle(color: Colors.white,fontSize: 12),)
                            ],
                          ),
                          SizedBox(
                            width: 65,
                          ),
                          Column(
                            children: [
                              CircleAvatar(
                                radius: 22,
                                child: Icon(Icons.expand_more,size: 30),
                                backgroundColor: Colors.grey,
                              ),
                              Text("vikash",style: TextStyle(color: Colors.white,fontSize: 12),)
                            ],
                          )

                        ],
                      )
                    ],
                  )
                ],
              ),
            ),


            Container(
              width: mediawidth,
              height: 190,
              color: Colors.black,
              child: Row(
                children: [
                  Column(
                    children: [
                      Row(
                        children: [

                          Padding(
                            padding: const EdgeInsets.only(right: 50,left: 60),
                            child: Text("Bills & recharge",style: TextStyle(color: Colors.white,fontSize: 16),),
                          ),

                          Padding(
                            padding: const EdgeInsets.only(left: 150),
                            child: Text("Manage",style: TextStyle(fontSize: 13,color: Color(0xffbe6bf0)),),
                          ),
                          Icon(Icons.expand_more,color: Color(0xffbe6bf0),)
                        ],
                      ),
                      SizedBox(
                        height: 20,
                      ),
                      Row(
                        children: [
                          SizedBox(
                            width: 65,
                          ),
                          Column(
                            children: [
                              CircleAvatar(
                                radius: 22,
                                backgroundImage: NetworkImage("https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ416bYRGMOntjWo5np95gbPbTNFB6JOtWdVQ&s"),
                              ),
                              Text("vikash",style: TextStyle(color: Colors.white,fontSize: 12),)
                            ],
                          ),
                          SizedBox(
                            width: 65,
                          ),
                          Column(
                            children: [
                              CircleAvatar(
                                radius: 22,
                                backgroundImage: NetworkImage("https://upload.wikimedia.org/wikipedia/en/5/52/NBPDCL_logo.png"),
                              ),
                              Text("vikash",style: TextStyle(color: Colors.white,fontSize: 12),)
                            ],
                          ),
                          SizedBox(
                            width: 65,
                          ),
                          Column(
                            children: [
                              CircleAvatar(
                                radius: 22,
                                backgroundImage: NetworkImage("https://play-lh.googleusercontent.com/m1OmWsXLT8l2SVjaWEizo_0BvbgqxZ2VASScG_N7Vnqxrr4zD7fNxzmYDHdR5N9EhQ=w600-h300-pc0xffffff-pd"),
                              ),
                              Text("vikash",style: TextStyle(color: Colors.white,fontSize: 12),)
                            ],
                          ),
                          SizedBox(
                            width: 65,
                          ),
                          Column(
                            children: [
                              CircleAvatar(
                                radius: 22,
                                backgroundImage: NetworkImage("https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRyU3IkQVfj8_FiAbRlB_D1bKLjy1lBuw-6Zw&s"),
                              ),
                              Text("vikash",style: TextStyle(color: Colors.white,fontSize: 12),)
                            ],
                          )

                        ],
                      ),
                      SizedBox(
                        height: 15,
                      ),
                      Row(
                        children: [
                          SizedBox(
                            width: 65,
                          ),
                          Column(
                            children: [
                              CircleAvatar(
                                radius: 22,
                                backgroundColor: Colors.blue,
                                child: Icon(Icons.mobile_screen_share,color: Colors.white,),
                              ),
                              Text("vikash",style: TextStyle(color: Colors.white,fontSize: 12),)
                            ],
                          ),
                          SizedBox(
                            width: 65,
                          ),
                          Column(
                            children: [
                              CircleAvatar(
                                radius: 22,
                                backgroundColor: Colors.blue,
                                child: Icon(Icons.tv,color: Colors.white,),
                              ),
                              Text("vikash",style: TextStyle(color: Colors.white,fontSize: 12),)
                            ],
                          ),
                          SizedBox(
                            width: 65,
                          ),
                          Column(
                            children: [
                              CircleAvatar(
                                radius: 22,
                                backgroundColor: Colors.blue,
                                child: Icon(Icons.electric_meter_rounded,color: Colors.white,),
                              ),
                              Text("vikash",style: TextStyle(color: Colors.white,fontSize: 12),)
                            ],
                          ),
                          SizedBox(
                            width: 65,
                          ),
                          Column(
                            children: [
                              CircleAvatar(
                                radius: 22,
                                backgroundColor: Colors.blue,
                                child: Icon(Icons.install_mobile_rounded,color: Colors.white,),
                              ),
                              Text("vikash",style: TextStyle(color: Colors.white,fontSize: 12),)
                            ],
                          )

                        ],
                      )
                    ],
                  )
                ],
              ),
            ),

            Container(
              width: mediawidth,
              height: 290,
              color: Colors.black,
              child: Row(
                children: [
                  Column(
                    children: [
                      Row(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(right: 50,left: 60),
                            child: Text("Businesses",style: TextStyle(color: Colors.white,fontSize: 16),),
                          ),

                          Padding(
                            padding: const EdgeInsets.only(left: 180),
                            child: Text("Explore",style: TextStyle(fontSize: 13,color: Color(0xffbe6bf0)),),
                          ),
                          Icon(Icons.expand_more,color: Color(0xffbe6bf0),)
                        ],
                      ),
                      SizedBox(
                        height: 20,
                      ),
                      Row(
                        children: [
                          SizedBox(
                            width: 65,
                          ),
                          Column(
                            children: [
                              CircleAvatar(
                                backgroundColor: Colors.red,
                                radius: 22,
                                child: Text("M",style: TextStyle(fontSize: 23,color: Colors.white),),
                              ),
                              Text("Kumar",style: TextStyle(color: Colors.white,fontSize: 12),)
                            ],
                          ),
                          SizedBox(
                            width: 65,
                          ),
                          Column(
                            children: [
                              CircleAvatar(
                                backgroundColor: Colors.red,
                                radius: 22,
                                child: Text("Y",style: TextStyle(fontSize: 23,color: Colors.white),),
                              ),
                              Text("Kumar",style: TextStyle(color: Colors.white,fontSize: 12),)
                            ],
                          ),
                          SizedBox(
                            width: 65,
                          ),
                          Column(
                            children: [
                              CircleAvatar(
                                backgroundColor: Colors.red,
                                radius: 22,
                                child: Text("A",style: TextStyle(fontSize: 23,color: Colors.white),),
                              ),
                              Text("Kumar",style: TextStyle(color: Colors.white,fontSize: 12),)
                            ],
                          ),
                          SizedBox(
                            width: 65,
                          ),
                          Column(
                            children: [
                              CircleAvatar(
                                backgroundColor: Colors.grey,
                                radius: 22,
                                child: Icon(Icons.expand_more,size: 25,),
                              ),
                              Text("Kumar",style: TextStyle(color: Colors.white,fontSize: 12),)
                            ],
                          )

                        ],
                      ),

                      Row(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(right: 200,top: 18),
                            child: Text("Gift cards & more",style: TextStyle(fontSize: 16,color: Colors.white),),
                          ),
                        ],
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 50,top: 10),
                        child: Row(
                          children: [
                           Container(
                               width: 190,
                               height: 120,
                               decoration: BoxDecoration(borderRadius: BorderRadius.circular(20),color: Color(0xff110d09)),
                             child: Column(
                               crossAxisAlignment: CrossAxisAlignment.start,
                               children: [
                                 Padding(
                                   padding: const EdgeInsets.only(left: 6,top: 10),
                                   child: Icon(Icons.video_camera_back_outlined,color: Colors.blue,),
                                 ),
                                 Padding(
                                   padding: const EdgeInsets.only(left: 10),
                                   child: Text("Subscription",style: TextStyle(color: Colors.white,fontSize: 13),),
                                 ),
                                 Padding(
                                   padding: const EdgeInsets.only(left: 10),
                                   child: Text("Buy plans from leading",style: TextStyle(color: Colors.white,fontSize: 13),),
                                 ),
                                 Padding(
                                   padding: const EdgeInsets.only(left: 10),
                                   child: Text("OTT platforms",style: TextStyle(color: Colors.white,fontSize: 13),),
                                 ),
                                 Padding(
                                   padding: const EdgeInsets.only(left: 10,top: 7),
                                   child: Row(
                                     children: [
                                       CircleAvatar(
                                         radius: 8,
                                         backgroundImage: NetworkImage("https://upload.wikimedia.org/wikipedia/commons/d/d0/Zee_TV-2018.png"),
                                       ),
                                       CircleAvatar(
                                           radius: 8,
                                            backgroundImage: NetworkImage("https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTOSstizAL84o3jpc27QCKYLWE8b3QMJjzWxw&s"),
                                         ),
                                     ],
                                   ),
                                 )
                               ],
                             ),
                             ),
                          SizedBox(
                            width: 10,
                          ),
                          Container(
                                width: 190,
                                height: 120,
                                decoration: BoxDecoration(borderRadius: BorderRadius.circular(20),color: Color(0xff110d09)),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(left: 6,top: 10),
                                      child: Icon(Icons.card_giftcard,color: Colors.blue,),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.only(left: 10),
                                      child: Text("Subscription",style: TextStyle(color: Colors.white,fontSize: 13),),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.only(left: 10),
                                      child: Text("Buy plans from leading",style: TextStyle(color: Colors.white,fontSize: 13),),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.only(left: 10),
                                      child: Text("OTT platforms",style: TextStyle(color: Colors.white,fontSize: 13),),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.only(left: 10,top: 7),
                                      child: Row(
                                        children: [
                                          CircleAvatar(
                                            radius: 8,
                                            backgroundImage: NetworkImage("https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRUyITgyNP2_U_ogNb9_TknsLJpivZ607gvow&s"),
                                          ),
                                          CircleAvatar(
                                            radius: 8,
                                            backgroundImage: NetworkImage("https://store-images.s-microsoft.com/image/apps.14475.9007199266245695.9c915e5c-d0d3-411b-90e8-90213b159483.193a1d36-acfb-4f3f-bebd-807ab33293ee"),
                                          ),
                                          CircleAvatar(
                                            radius: 8,
                                            backgroundImage: NetworkImage("https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR2yg5CsAdCgpfZD6bfr2bEcGol_oBmR1OYFg&s"),
                                          ),
                                        ],
                                      ),
                                    )
                                  ],
                                ),
                              ),
                          ],
                        ),
                      )
                    ],
                  )
                ],
              ),
            ),
            Container(
              width: mediawidth,
              height: 500,
              color: Colors.red,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 50),
                        child: Text("Offers & rewards",style: TextStyle(color: Colors.white,fontSize: 15),),
                      )
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 50,top: 12),
                    child: Row(
                      children: [
                        Column(
                          children: [
                            CircleAvatar(
                              radius: 22,
                            ),
                            Text("Rewards",style: TextStyle(color: Colors.white,fontSize: 12),)
                          ],
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 35),
                          child: Column(
                            children: [
                              CircleAvatar(
                                radius: 22,
                              ),
                              Text("Offers",style: TextStyle(fontSize: 12,color: Colors.white),)
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 35),
                          child: Column(
                            children: [
                              CircleAvatar(
                                radius: 22,
                              ),
                              Text("Referrals",style: TextStyle(fontSize: 12,color: Colors.white),)
                            ],
                          ),
                        )

                      ],
                    ),
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  Row(
                    children: [
                      Stack(
                        children: [
                          Container(
                            width: 410,
                            height: 150,
                            margin: EdgeInsets.only(left: 50,right: 20),
                            decoration: BoxDecoration(borderRadius: BorderRadius.circular(20),color: Colors.green),
                            child: Row(
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text("Tuesday Treats!"),
                                    Text("20 Cashback,limited to"),
                                    Text("1st 10 lakh winners")
                                  ],
                                ),
                                Positioned(
                                  left: -120,
                                  child: SizedBox(
                                    width: 100,
                                    height: 150,
                                    child: Image.asset("asset/money.png"),
                                  ),
                                )
                              ],
                            ),
                          ),
                        ],
                      )
                    ],
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}






























