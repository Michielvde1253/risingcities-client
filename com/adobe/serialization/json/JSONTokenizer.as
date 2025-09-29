package com.adobe.serialization.json
{
   public class JSONTokenizer
   {
      private var ch:String;
      
      private var loc:int;
      
      private var jsonString:String;
      
      private var strict:Boolean;
      
      private var controlCharsRegExp:RegExp;
      
      private var obj:Object;
      
      public function JSONTokenizer(param1:String, param2:Boolean)
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_)
         {
            this.controlCharsRegExp = /[\x00-\x1F]/;
            if(!_loc4_)
            {
               super();
               if(!_loc4_)
               {
                  this.jsonString = param1;
                  if(_loc3_ || Boolean(this))
                  {
                  }
               }
               this.strict = param2;
               if(!(_loc4_ && Boolean(param1)))
               {
                  this.loc = 0;
                  if(_loc3_ || _loc3_)
                  {
                  }
               }
            }
            §§goto(addr72);
         }
         this.nextChar();
         addr72:
      }
      
      private function skipComments() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc1_))
         {
            if(this.ch == "/")
            {
               if(!(_loc3_ && _loc3_))
               {
                  this.nextChar();
               }
            }
            §§goto(addr297);
         }
         §§push(this.ch);
         loop0:
         while(true)
         {
            var _loc1_:* = §§pop();
            if(_loc2_ || _loc1_)
            {
               §§push("/");
               if(!_loc3_)
               {
                  §§push(_loc1_);
                  if(_loc2_ || Boolean(this))
                  {
                     if(§§pop() === §§pop())
                     {
                        if(!(_loc3_ && _loc3_))
                        {
                           §§push(0);
                           if(_loc3_ && _loc3_)
                           {
                           }
                        }
                        §§goto(addr295);
                     }
                     else
                     {
                        §§push("*");
                     }
                  }
                  §§goto(addr281);
               }
               addr281:
               if(§§pop() !== §§pop())
               {
                  §§push(2);
               }
               addr295:
               loop7:
               switch(§§pop())
               {
                  case 0:
                     loop1:
                     while(true)
                     {
                        this.nextChar();
                        if(!_loc3_)
                        {
                           §§push(this.ch);
                           if(!(_loc2_ || _loc3_))
                           {
                              continue loop0;
                           }
                           §§push("\n");
                           if(!_loc3_)
                           {
                              §§push(§§pop() == §§pop());
                              if(_loc2_ || _loc3_)
                              {
                                 §§push(!§§pop());
                                 if(_loc2_)
                                 {
                                    if(§§pop())
                                    {
                                       if(_loc2_ || _loc3_)
                                       {
                                          §§pop();
                                          if(!(_loc3_ && _loc1_))
                                          {
                                             addr197:
                                             §§push(this.ch);
                                             if(!_loc3_)
                                             {
                                                §§push("");
                                                if(!(_loc3_ && _loc3_))
                                                {
                                                   §§push(§§pop() == §§pop());
                                                   if(_loc3_)
                                                   {
                                                   }
                                                }
                                             }
                                             while(true)
                                             {
                                                §§push("");
                                             }
                                             addr197:
                                          }
                                          break;
                                       }
                                    }
                                 }
                                 §§push(!§§pop());
                              }
                              if(!§§pop())
                              {
                                 if(_loc2_ || _loc1_)
                                 {
                                    this.nextChar();
                                    if(_loc2_ || Boolean(this))
                                    {
                                       break loop7;
                                    }
                                    addr149:
                                    loop2:
                                    while(true)
                                    {
                                       this.nextChar();
                                       if(!(_loc3_ && _loc3_))
                                       {
                                          §§push(this.ch);
                                          if(!(_loc3_ && _loc1_))
                                          {
                                             §§push("/");
                                             if(!_loc3_)
                                             {
                                                if(§§pop() != §§pop())
                                                {
                                                   break loop1;
                                                }
                                                if(_loc2_ || _loc3_)
                                                {
                                                   this.nextChar();
                                                   if(_loc3_)
                                                   {
                                                   }
                                                }
                                             }
                                          }
                                          §§goto(addr197);
                                       }
                                       addr206:
                                       while(true)
                                       {
                                          §§push(this.ch);
                                          if(!_loc3_)
                                          {
                                             §§push("*");
                                             if(_loc2_ || Boolean(this))
                                             {
                                                if(§§pop() != §§pop())
                                                {
                                                   this.nextChar();
                                                   if(!(_loc3_ && _loc2_))
                                                   {
                                                      break loop1;
                                                   }
                                                   addr233:
                                                   break loop7;
                                                }
                                                if(!_loc2_)
                                                {
                                                   break loop7;
                                                }
                                                continue loop2;
                                             }
                                          }
                                          §§goto(addr197);
                                       }
                                    }
                                 }
                                 break loop7;
                              }
                              continue;
                           }
                           while(true)
                           {
                              if(§§pop() == §§pop())
                              {
                                 if(!_loc3_)
                                 {
                                    this.parseError("Multi-line comment not closed");
                                    if(_loc3_)
                                    {
                                    }
                                    break;
                                 }
                              }
                              §§goto(addr206);
                           }
                           §§goto(addr233);
                        }
                        break;
                     }
                     while(true)
                     {
                        §§push(this.ch);
                        if(!_loc2_)
                        {
                           break;
                        }
                        §§goto(addr197);
                     }
                     continue;
                  case 1:
                     this.nextChar();
                     if(!(_loc3_ && Boolean(this)))
                     {
                        §§goto(addr206);
                     }
                     §§goto(addr149);
                  default:
                     §§push(this);
                     §§push("Unexpected ");
                     if(!(_loc3_ && _loc3_))
                     {
                        §§push(§§pop() + this.ch);
                        if(_loc3_)
                        {
                        }
                        addr225:
                        §§pop().parseError(§§pop());
                        if(_loc2_ || _loc3_)
                        {
                           §§goto(addr233);
                        }
                        break;
                     }
                     §§goto(addr225);
                     §§push(§§pop() + " encountered (expecting \'/\' or \'*\' )");
               }
               addr297:
               return;
               §§push(_loc1_);
            }
            §§push(1);
            if(_loc2_ || _loc3_)
            {
            }
            §§goto(addr295);
         }
      }
      
      private function isDigit(param1:String) : Boolean
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            addr64:
            §§push(param1);
            if(_loc2_ || _loc2_)
            {
               §§push("0");
               if(_loc2_ || Boolean(this))
               {
                  §§push(§§pop() >= §§pop());
                  if(!(_loc3_ && Boolean(param1)))
                  {
                     if(§§pop())
                     {
                        if(_loc2_ || _loc2_)
                        {
                           §§pop();
                        }
                     }
                  }
                  §§goto(addr66);
               }
               addr65:
               addr66:
               return §§pop();
               §§push(§§pop() <= §§pop());
            }
            §§goto(addr65);
            §§push("9");
         }
         §§goto(addr64);
         §§push(param1);
      }
      
      private function readNumber() : JSONToken
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc3_:JSONToken = null;
         var _loc1_:* = "";
         if(_loc5_)
         {
            §§push(this.ch);
            if(!_loc4_)
            {
               §§push("-");
               if(_loc5_ || _loc2_)
               {
                  if(§§pop() == §§pop())
                  {
                     if(!_loc4_)
                     {
                        §§push(_loc1_);
                        if(!(_loc4_ && Boolean(_loc3_)))
                        {
                           §§push("-");
                           if(_loc5_)
                           {
                              _loc1_ = §§pop() + §§pop();
                              if(_loc5_)
                              {
                                 this.nextChar();
                                 if(_loc5_)
                                 {
                                 }
                                 addr379:
                                 §§push(this.ch);
                                 if(!_loc4_)
                                 {
                                    §§push(".");
                                    if(_loc5_ || Boolean(_loc3_))
                                    {
                                       if(§§pop() == §§pop())
                                       {
                                          if(_loc5_)
                                          {
                                             §§push(_loc1_);
                                             if(!(_loc4_ && Boolean(this)))
                                             {
                                                addr402:
                                                §§push(".");
                                                if(!_loc4_)
                                                {
                                                   §§push(§§pop() + §§pop());
                                                   if(_loc5_ || Boolean(_loc1_))
                                                   {
                                                      _loc1_ = §§pop();
                                                      if(!_loc4_)
                                                      {
                                                         addr423:
                                                         this.nextChar();
                                                         if(_loc5_ || Boolean(this))
                                                         {
                                                            §§push(this.isDigit(this.ch));
                                                            if(_loc5_)
                                                            {
                                                               if(!§§pop())
                                                               {
                                                                  if(!_loc4_)
                                                                  {
                                                                     this.parseError("Expecting a digit");
                                                                     if(_loc5_ || Boolean(_loc3_))
                                                                     {
                                                                     }
                                                                     addr597:
                                                                     this.nextChar();
                                                                     if(_loc5_ || Boolean(_loc1_))
                                                                     {
                                                                        §§push(this.ch);
                                                                        if(_loc5_)
                                                                        {
                                                                           §§push("+");
                                                                           if(_loc5_ || Boolean(_loc3_))
                                                                           {
                                                                           }
                                                                           addr653:
                                                                           §§push(§§pop() == §§pop());
                                                                           if(!_loc4_)
                                                                           {
                                                                              addr656:
                                                                              if(§§pop())
                                                                              {
                                                                                 if(_loc4_)
                                                                                 {
                                                                                 }
                                                                              }
                                                                              §§push(this.isDigit(this.ch));
                                                                              if(_loc5_)
                                                                              {
                                                                                 addr703:
                                                                                 if(!§§pop())
                                                                                 {
                                                                                    if(!(_loc4_ && Boolean(_loc3_)))
                                                                                    {
                                                                                       addr711:
                                                                                       this.parseError("Scientific notation number needs exponent value");
                                                                                       addr738:
                                                                                       if(_loc4_ && Boolean(this))
                                                                                       {
                                                                                       }
                                                                                       while(true)
                                                                                       {
                                                                                          this.nextChar();
                                                                                          if(_loc4_ && Boolean(this))
                                                                                          {
                                                                                          }
                                                                                          break;
                                                                                       }
                                                                                       addr738:
                                                                                    }
                                                                                 }
                                                                              }
                                                                           }
                                                                           while(true)
                                                                           {
                                                                              if(§§pop())
                                                                              {
                                                                                 §§push(_loc1_);
                                                                                 if(!_loc4_)
                                                                                 {
                                                                                    while(true)
                                                                                    {
                                                                                       §§push(this.ch);
                                                                                       addr728:
                                                                                       while(true)
                                                                                       {
                                                                                          §§push(§§pop() + §§pop());
                                                                                       }
                                                                                    }
                                                                                    addr726:
                                                                                 }
                                                                                 while(true)
                                                                                 {
                                                                                    _loc1_ = §§pop();
                                                                                    if(_loc5_ || Boolean(_loc1_))
                                                                                    {
                                                                                       §§goto(addr738);
                                                                                    }
                                                                                 }
                                                                                 addr730:
                                                                              }
                                                                           }
                                                                           addr751:
                                                                        }
                                                                        addr662:
                                                                        §§push(this.ch);
                                                                        if(!(_loc4_ && Boolean(this)))
                                                                        {
                                                                           addr671:
                                                                           §§push(§§pop() + §§pop());
                                                                           if(_loc5_ || Boolean(_loc3_))
                                                                           {
                                                                           }
                                                                           §§goto(addr726);
                                                                        }
                                                                        §§goto(addr728);
                                                                     }
                                                                     while(true)
                                                                     {
                                                                        §§goto(addr751);
                                                                     }
                                                                     addr747:
                                                                  }
                                                               }
                                                               while(true)
                                                               {
                                                                  §§push(this.isDigit(this.ch));
                                                                  if(!(_loc4_ && Boolean(_loc1_)))
                                                                  {
                                                                     if(!§§pop())
                                                                     {
                                                                        if(_loc4_ && Boolean(_loc1_))
                                                                        {
                                                                        }
                                                                     }
                                                                     else
                                                                     {
                                                                        §§push(_loc1_);
                                                                        if(_loc5_ || _loc2_)
                                                                        {
                                                                           while(true)
                                                                           {
                                                                              §§push(this.ch);
                                                                              if(_loc5_ || Boolean(_loc3_))
                                                                              {
                                                                                 while(true)
                                                                                 {
                                                                                    §§push(§§pop() + §§pop());
                                                                                    if(_loc5_ || Boolean(_loc1_))
                                                                                    {
                                                                                    }
                                                                                    break;
                                                                                 }
                                                                                 addr470:
                                                                              }
                                                                              break;
                                                                           }
                                                                           §§goto(addr671);
                                                                           addr461:
                                                                        }
                                                                     }
                                                                  }
                                                                  break;
                                                               }
                                                               addr496:
                                                            }
                                                            addr530:
                                                            §§push(§§pop());
                                                            if(!(_loc4_ && Boolean(_loc3_)))
                                                            {
                                                               if(!§§pop())
                                                               {
                                                                  if(!(_loc4_ && _loc2_))
                                                                  {
                                                                     §§pop();
                                                                     if(_loc4_ && Boolean(_loc3_))
                                                                     {
                                                                     }
                                                                     §§goto(addr738);
                                                                  }
                                                                  §§goto(addr656);
                                                               }
                                                               addr569:
                                                               if(§§pop())
                                                               {
                                                                  if(_loc5_ || Boolean(this))
                                                                  {
                                                                     §§push(_loc1_);
                                                                     if(!(_loc4_ && Boolean(_loc1_)))
                                                                     {
                                                                        addr585:
                                                                        §§push("e");
                                                                        if(!(_loc4_ && Boolean(_loc3_)))
                                                                        {
                                                                           addr593:
                                                                           §§push(§§pop() + §§pop());
                                                                        }
                                                                        §§goto(addr653);
                                                                     }
                                                                     §§goto(addr662);
                                                                  }
                                                                  §§goto(addr738);
                                                               }
                                                            }
                                                            if(!§§pop())
                                                            {
                                                               if(_loc5_ || Boolean(_loc1_))
                                                               {
                                                                  addr635:
                                                                  §§pop();
                                                                  if(!(_loc4_ && Boolean(_loc3_)))
                                                                  {
                                                                     addr643:
                                                                     §§push(this.ch);
                                                                     if(_loc5_ || Boolean(_loc3_))
                                                                     {
                                                                        addr652:
                                                                        §§goto(addr653);
                                                                        §§push("-");
                                                                     }
                                                                     §§goto(addr662);
                                                                  }
                                                                  §§goto(addr711);
                                                               }
                                                               §§goto(addr703);
                                                            }
                                                            §§goto(addr656);
                                                         }
                                                         addr752:
                                                         var _loc2_:Number = Number(_loc1_);
                                                         if(!(_loc4_ && Boolean(_loc2_)))
                                                         {
                                                            §§push(isFinite(_loc2_));
                                                            if(_loc5_ || Boolean(_loc1_))
                                                            {
                                                               if(§§pop())
                                                               {
                                                                  if(!(_loc4_ && Boolean(_loc3_)))
                                                                  {
                                                                     §§pop();
                                                                     §§goto(addr846);
                                                                  }
                                                               }
                                                            }
                                                            if(§§pop())
                                                            {
                                                               if(_loc5_ || Boolean(_loc3_))
                                                               {
                                                               }
                                                               §§goto(addr846);
                                                            }
                                                            addr830:
                                                            §§push(this);
                                                            §§push("Number ");
                                                            if(_loc5_ || Boolean(this))
                                                            {
                                                               §§push(§§pop() + _loc2_);
                                                               if(_loc4_)
                                                               {
                                                               }
                                                               §§goto(addr845);
                                                            }
                                                            addr845:
                                                            §§pop().parseError(§§pop());
                                                            addr846:
                                                            if(!(_loc4_ && Boolean(this)))
                                                            {
                                                               §§push(!isNaN(_loc2_));
                                                            }
                                                            return null;
                                                            §§push(§§pop() + " is not valid!");
                                                         }
                                                         _loc3_ = new JSONToken();
                                                         if(_loc5_)
                                                         {
                                                            _loc3_.type = JSONTokenType.NUMBER;
                                                            if(!_loc4_)
                                                            {
                                                               _loc3_.value = _loc2_;
                                                               if(_loc4_)
                                                               {
                                                               }
                                                            }
                                                            return _loc3_;
                                                         }
                                                         §§goto(addr830);
                                                      }
                                                      §§push(_loc1_);
                                                      if(_loc5_)
                                                      {
                                                         §§goto(addr662);
                                                      }
                                                      §§goto(addr730);
                                                   }
                                                   _loc1_ = §§pop();
                                                   if(!_loc4_)
                                                   {
                                                      §§goto(addr597);
                                                   }
                                                   §§goto(addr747);
                                                }
                                                addr561:
                                                §§push(§§pop() == §§pop());
                                                if(!(_loc4_ && Boolean(_loc1_)))
                                                {
                                                   §§goto(addr569);
                                                }
                                                §§goto(addr656);
                                             }
                                             while(true)
                                             {
                                                _loc1_ = §§pop();
                                                if(!(_loc4_ && Boolean(_loc1_)))
                                                {
                                                   this.nextChar();
                                                   if(_loc5_ || Boolean(this))
                                                   {
                                                      §§goto(addr496);
                                                   }
                                                }
                                                §§goto(addr752);
                                             }
                                             addr479:
                                          }
                                          §§push(this.ch);
                                          if(_loc5_)
                                          {
                                             §§push("E");
                                             if(_loc5_)
                                             {
                                                §§goto(addr561);
                                             }
                                             §§goto(addr593);
                                          }
                                          §§goto(addr585);
                                       }
                                       §§push(this.ch);
                                       if(!_loc4_)
                                       {
                                          §§push("e");
                                          if(!(_loc4_ && Boolean(_loc3_)))
                                          {
                                             §§push(§§pop() == §§pop());
                                             if(!_loc4_)
                                             {
                                                §§goto(addr530);
                                             }
                                             §§goto(addr635);
                                          }
                                       }
                                       §§goto(addr652);
                                    }
                                    §§push(§§pop() == §§pop());
                                    if(!(_loc4_ && Boolean(_loc1_)))
                                    {
                                       §§goto(addr530);
                                       §§push(§§pop());
                                    }
                                    §§goto(addr656);
                                 }
                                 addr680:
                                 _loc1_ = §§pop();
                                 if(!(_loc4_ && Boolean(_loc1_)))
                                 {
                                    addr688:
                                    this.nextChar();
                                    if(!(_loc4_ && Boolean(_loc2_)))
                                    {
                                       §§goto(addr656);
                                    }
                                 }
                                 §§goto(addr703);
                                 addr329:
                                 addr156:
                              }
                              addr79:
                              §§push(this.ch);
                              if(_loc5_)
                              {
                                 §§push("0");
                                 if(_loc4_ && Boolean(_loc1_))
                                 {
                                 }
                                 addr196:
                                 §§push(§§pop() == §§pop());
                                 if(!(_loc4_ && Boolean(_loc3_)))
                                 {
                                    addr204:
                                    if(§§pop())
                                    {
                                       addr250:
                                       if(_loc5_ || Boolean(_loc2_))
                                       {
                                          §§push(_loc1_);
                                          if(!(_loc4_ && Boolean(this)))
                                          {
                                             addr220:
                                             §§push(this.ch);
                                             if(!(_loc4_ && Boolean(_loc2_)))
                                             {
                                                addr229:
                                                §§push(§§pop() + §§pop());
                                                if(_loc5_ || Boolean(_loc2_))
                                                {
                                                   _loc1_ = §§pop();
                                                   if(!_loc4_)
                                                   {
                                                      this.nextChar();
                                                      if(_loc4_ && Boolean(this))
                                                      {
                                                      }
                                                      addr275:
                                                      while(true)
                                                      {
                                                         §§push(this.isHexDigit(this.ch));
                                                         if(_loc5_ || Boolean(this))
                                                         {
                                                            if(!§§pop())
                                                            {
                                                               if(_loc5_ || Boolean(_loc3_))
                                                               {
                                                               }
                                                               §§goto(addr711);
                                                            }
                                                            else
                                                            {
                                                               §§push(_loc1_);
                                                               if(!(_loc4_ && Boolean(_loc2_)))
                                                               {
                                                                  §§push(this.ch);
                                                                  if(_loc5_)
                                                                  {
                                                                     §§push(§§pop() + §§pop());
                                                                     if(_loc5_ || Boolean(_loc1_))
                                                                     {
                                                                        _loc1_ = §§pop();
                                                                        if(_loc5_ || Boolean(this))
                                                                        {
                                                                           this.nextChar();
                                                                           if(_loc5_)
                                                                           {
                                                                              continue;
                                                                           }
                                                                           §§goto(addr643);
                                                                        }
                                                                        §§goto(addr711);
                                                                     }
                                                                     §§goto(addr662);
                                                                  }
                                                                  else
                                                                  {
                                                                     §§goto(addr470);
                                                                  }
                                                               }
                                                               §§goto(addr561);
                                                            }
                                                         }
                                                         break;
                                                      }
                                                      §§goto(addr703);
                                                      addr271:
                                                   }
                                                }
                                                addr260:
                                                §§push(this.ch);
                                             }
                                             §§push(§§pop() + §§pop());
                                          }
                                       }
                                       §§push(this.isHexDigit(this.ch));
                                    }
                                    §§goto(addr329);
                                 }
                                 if(§§pop())
                                 {
                                    if(!_loc4_)
                                    {
                                       addr257:
                                       §§push(_loc1_);
                                       if(_loc5_)
                                       {
                                          §§goto(addr260);
                                       }
                                    }
                                 }
                                 else
                                 {
                                    this.parseError("Number in hex format require at least one hex digit after \"0x\"");
                                 }
                                 §§goto(addr275);
                              }
                              §§goto(addr196);
                              §§push("x");
                           }
                        }
                        _loc1_ = §§pop();
                        if(_loc5_)
                        {
                        }
                        §§goto(addr271);
                     }
                     addr267:
                     this.nextChar();
                     if(_loc4_)
                     {
                     }
                     §§goto(addr275);
                  }
                  §§push(this.isDigit(this.ch));
                  if(_loc5_ || Boolean(_loc2_))
                  {
                     if(!§§pop())
                     {
                        if(!_loc4_)
                        {
                           this.parseError("Expecting a digit");
                           if(_loc5_ || Boolean(_loc3_))
                           {
                           }
                           §§goto(addr156);
                        }
                        §§goto(addr257);
                     }
                     §§goto(addr79);
                  }
                  addr166:
                  §§push(!§§pop());
                  if(_loc5_ || Boolean(_loc3_))
                  {
                     addr174:
                     if(§§pop())
                     {
                        if(_loc5_ || Boolean(this))
                        {
                           §§pop();
                           if(!_loc4_)
                           {
                              §§push(this.ch);
                              if(!(_loc4_ && Boolean(this)))
                              {
                                 §§goto(addr79);
                              }
                              §§goto(addr260);
                           }
                           §§goto(addr267);
                        }
                     }
                  }
                  §§goto(addr204);
               }
               if(§§pop() == §§pop())
               {
                  if(_loc5_)
                  {
                     §§push(_loc1_);
                     if(_loc5_ || Boolean(this))
                     {
                     }
                     §§goto(addr220);
                  }
               }
               else
               {
                  while(true)
                  {
                     §§push(this.isDigit(this.ch));
                     if(!_loc4_)
                     {
                        if(!§§pop())
                        {
                           if(_loc5_)
                           {
                              §§goto(addr379);
                           }
                           §§goto(addr688);
                        }
                        else
                        {
                           §§push(_loc1_);
                           if(!(_loc4_ && Boolean(_loc3_)))
                           {
                              §§push(this.ch);
                              if(!(_loc4_ && Boolean(_loc1_)))
                              {
                                 §§push(§§pop() + §§pop());
                                 if(_loc5_ || Boolean(_loc3_))
                                 {
                                    _loc1_ = §§pop();
                                    if(!(_loc4_ && Boolean(this)))
                                    {
                                       this.nextChar();
                                       if(_loc5_)
                                       {
                                          continue;
                                       }
                                       §§goto(addr423);
                                    }
                                    §§goto(addr643);
                                 }
                                 §§goto(addr461);
                              }
                              §§goto(addr671);
                           }
                        }
                     }
                     break;
                  }
                  §§goto(addr569);
               }
               §§goto(addr479);
            }
            §§push(this.ch);
            if(_loc5_)
            {
               §§push(§§pop() + §§pop());
               if(_loc5_)
               {
                  _loc1_ = §§pop();
                  if(_loc5_ || Boolean(this))
                  {
                     this.nextChar();
                     if(!(_loc4_ && Boolean(_loc3_)))
                     {
                        §§push(this.isDigit(this.ch));
                        if(_loc5_ || Boolean(_loc1_))
                        {
                           if(§§pop())
                           {
                              if(_loc4_ && Boolean(this))
                              {
                                 §§goto(addr250);
                              }
                           }
                           else
                           {
                              §§push(this.strict);
                              if(_loc5_ || Boolean(_loc2_))
                              {
                                 §§goto(addr166);
                              }
                              §§goto(addr174);
                           }
                           §§goto(addr379);
                        }
                        §§goto(addr204);
                     }
                     §§goto(addr275);
                  }
                  §§goto(addr267);
               }
               §§goto(addr79);
            }
            §§goto(addr229);
         }
         this.parseError("A digit cannot immediately follow 0");
         if(!(_loc4_ && Boolean(this)))
         {
            §§goto(addr379);
         }
         else
         {
            §§goto(addr267);
         }
      }
      
      public function unescapeString(param1:String) : String
      {
         var _loc12_:Boolean = false;
         var _loc13_:Boolean = true;
         var _loc6_:* = undefined;
         var _loc7_:* = undefined;
         var _loc8_:* = undefined;
         var _loc9_:* = undefined;
         var _loc10_:* = undefined;
         if(_loc13_)
         {
            §§push(this.strict);
            if(!(_loc12_ && Boolean(_loc2_)))
            {
               §§push(§§pop());
               if(_loc13_)
               {
                  if(§§pop())
                  {
                     if(_loc13_ || Boolean(_loc3_))
                     {
                        §§pop();
                        if(!_loc12_)
                        {
                           §§push(Boolean(this.controlCharsRegExp.test(param1)));
                        }
                     }
                  }
               }
            }
            if(§§pop())
            {
               if(_loc13_ || Boolean(_loc3_))
               {
               }
            }
            addr71:
            var _loc2_:* = "";
            var _loc3_:* = 0;
            var _loc4_:* = 0;
            var _loc5_:int = param1.length;
            while(true)
            {
               §§push(param1);
               if(_loc13_)
               {
                  §§push(int(§§pop().indexOf("\\",_loc4_)));
                  if(!(_loc12_ && Boolean(param1)))
                  {
                     _loc3_ = §§pop();
                     if(_loc13_)
                     {
                        §§push(_loc3_);
                        if(_loc13_)
                        {
                           addr155:
                           §§push(0);
                           if(_loc13_ || Boolean(this))
                           {
                              if(§§pop() < §§pop())
                              {
                                 §§push(_loc2_);
                                 if(!_loc12_)
                                 {
                                    §§push(param1);
                                 }
                                 break;
                              }
                              if(!_loc12_)
                              {
                                 §§push(_loc2_);
                                 if(!(_loc12_ && Boolean(_loc2_)))
                                 {
                                    addr721:
                                    §§push(param1);
                                    if(!_loc12_)
                                    {
                                       §§push(_loc4_);
                                       if(_loc13_ || Boolean(_loc2_))
                                       {
                                          §§push(§§pop() + §§pop().substr(§§pop(),_loc3_ - _loc4_));
                                          if(_loc13_)
                                          {
                                             _loc2_ = §§pop();
                                             if(_loc13_)
                                             {
                                             }
                                             addr731:
                                             §§push(_loc2_);
                                             addr727:
                                          }
                                       }
                                    }
                                    §§push(§§pop() + §§pop().substr(§§pop()));
                                    if(!_loc12_)
                                    {
                                       break;
                                    }
                                 }
                                 return §§pop();
                              }
                              §§push(_loc3_);
                              if(_loc13_)
                              {
                              }
                              §§goto(addr721);
                              §§push(_loc4_);
                           }
                           §§push(§§pop() + §§pop());
                           if(_loc13_ || Boolean(_loc2_))
                           {
                              §§push(§§pop());
                              if(_loc13_ || Boolean(this))
                              {
                              }
                              addr176:
                              §§push(§§pop() + 1);
                           }
                           _loc6_ = §§pop();
                           _loc7_ = param1.charAt(_loc6_);
                           if(_loc13_)
                           {
                              var _loc11_:* = _loc7_;
                              if(_loc13_ || Boolean(_loc2_))
                              {
                                 §§push("\"");
                                 if(_loc13_)
                                 {
                                    if(§§pop() === _loc11_)
                                    {
                                       if(!(_loc12_ && Boolean(_loc2_)))
                                       {
                                          §§push(0);
                                          if(_loc12_ && Boolean(this))
                                          {
                                             addr632:
                                          }
                                       }
                                       else
                                       {
                                          addr682:
                                          §§push(7);
                                          if(!_loc12_)
                                          {
                                             addr685:
                                          }
                                          else
                                          {
                                             addr697:
                                          }
                                       }
                                    }
                                    else
                                    {
                                       §§push("\\");
                                       if(_loc13_)
                                       {
                                          if(§§pop() === _loc11_)
                                          {
                                             if(!_loc12_)
                                             {
                                                §§push(1);
                                                if(_loc13_)
                                                {
                                                }
                                             }
                                             else
                                             {
                                                addr582:
                                                §§push(2);
                                                if(!(_loc13_ || Boolean(param1)))
                                                {
                                                   addr669:
                                                }
                                             }
                                          }
                                          else
                                          {
                                             §§push("n");
                                             if(!(_loc12_ && Boolean(_loc3_)))
                                             {
                                                if(§§pop() === _loc11_)
                                                {
                                                   if(!(_loc12_ && Boolean(_loc3_)))
                                                   {
                                                      §§goto(addr582);
                                                   }
                                                   else
                                                   {
                                                      addr629:
                                                      §§push(4);
                                                      if(!_loc12_)
                                                      {
                                                         §§goto(addr632);
                                                      }
                                                      else
                                                      {
                                                         §§goto(addr685);
                                                      }
                                                   }
                                                }
                                                else
                                                {
                                                   §§push("r");
                                                   if(!_loc12_)
                                                   {
                                                      if(§§pop() === _loc11_)
                                                      {
                                                         if(_loc13_ || Boolean(_loc3_))
                                                         {
                                                            §§push(3);
                                                            if(_loc12_ && Boolean(_loc2_))
                                                            {
                                                               §§goto(addr697);
                                                            }
                                                         }
                                                      }
                                                      else
                                                      {
                                                         §§push("t");
                                                         if(_loc12_ && Boolean(_loc2_))
                                                         {
                                                         }
                                                         addr687:
                                                         if(§§pop() === _loc11_)
                                                         {
                                                            addr689:
                                                            §§push(8);
                                                            if(_loc13_ || Boolean(_loc3_))
                                                            {
                                                               §§goto(addr697);
                                                            }
                                                         }
                                                         else
                                                         {
                                                            §§push(9);
                                                         }
                                                      }
                                                   }
                                                }
                                             }
                                             addr673:
                                             if(§§pop() === _loc11_)
                                             {
                                                if(!(_loc12_ && Boolean(_loc2_)))
                                                {
                                                   §§goto(addr682);
                                                }
                                             }
                                             else
                                             {
                                                §§goto(addr687);
                                                §§push("b");
                                             }
                                             §§goto(addr689);
                                          }
                                       }
                                       if(§§pop() === _loc11_)
                                       {
                                          if(_loc13_ || Boolean(_loc2_))
                                          {
                                             §§goto(addr629);
                                          }
                                       }
                                       else
                                       {
                                          §§push("u");
                                          if(!_loc12_)
                                          {
                                             if(§§pop() === _loc11_)
                                             {
                                                if(!(_loc13_ || Boolean(_loc3_)))
                                                {
                                                   addr666:
                                                   §§push(6);
                                                   if(_loc12_)
                                                   {
                                                      §§goto(addr697);
                                                   }
                                                }
                                                §§goto(addr669);
                                             }
                                             else
                                             {
                                                §§push("f");
                                                if(_loc12_ && Boolean(param1))
                                                {
                                                }
                                                §§goto(addr687);
                                             }
                                          }
                                       }
                                    }
                                    addr709:
                                    if(!_loc12_)
                                    {
                                       switch(§§pop())
                                       {
                                          case 0:
                                             §§push(_loc2_);
                                             if(_loc13_)
                                             {
                                                §§push("\"");
                                                if(_loc13_ || Boolean(_loc2_))
                                                {
                                                   §§push(§§pop() + §§pop());
                                                   if(_loc12_)
                                                   {
                                                      addr274:
                                                      _loc2_ = §§pop();
                                                      if(!_loc12_)
                                                      {
                                                         addr277:
                                                      }
                                                      break;
                                                   }
                                                   _loc2_ = §§pop();
                                                   if(_loc12_)
                                                   {
                                                      addr253:
                                                   }
                                                }
                                                addr715:
                                                §§push(_loc4_);
                                             }
                                             else
                                             {
                                                addr258:
                                                §§push("\r");
                                                if(!_loc13_)
                                                {
                                                   addr271:
                                                   §§push(§§pop() + §§pop());
                                                   if(_loc13_)
                                                   {
                                                      §§goto(addr274);
                                                   }
                                                   §§goto(addr715);
                                                }
                                                addr280:
                                                _loc8_ = §§pop();
                                                if(!(_loc12_ && Boolean(_loc3_)))
                                                {
                                                   §§push(_loc4_);
                                                   if(!_loc12_)
                                                   {
                                                      if(§§pop() + 4 > _loc5_)
                                                      {
                                                         if(_loc13_)
                                                         {
                                                         }
                                                      }
                                                      addr301:
                                                      §§push(_loc4_);
                                                   }
                                                   _loc9_ = §§pop();
                                                   if(_loc13_ || Boolean(param1))
                                                   {
                                                      while(true)
                                                      {
                                                         if(_loc9_ < _loc4_ + 4)
                                                         {
                                                            §§push(param1);
                                                            if(_loc12_)
                                                            {
                                                               break;
                                                            }
                                                            _loc10_ = §§pop().charAt(_loc9_);
                                                            if(_loc13_)
                                                            {
                                                               if(!this.isHexDigit(_loc10_))
                                                               {
                                                                  if(!(_loc12_ && Boolean(this)))
                                                                  {
                                                                     §§push(this);
                                                                     §§push("Excepted a hex digit, but found: ");
                                                                     if(!(_loc12_ && Boolean(_loc3_)))
                                                                     {
                                                                        §§push(§§pop() + _loc10_);
                                                                     }
                                                                     §§pop().parseError(§§pop());
                                                                  }
                                                               }
                                                            }
                                                            _loc8_ += _loc10_;
                                                            _loc9_++;
                                                            continue;
                                                         }
                                                         if(_loc13_ || Boolean(this))
                                                         {
                                                            §§push(_loc2_);
                                                            if(!_loc12_)
                                                            {
                                                               §§push(§§pop() + String.fromCharCode(parseInt(_loc8_,16)));
                                                               if(_loc12_ && Boolean(param1))
                                                               {
                                                                  addr457:
                                                                  §§push("/");
                                                                  if(!(_loc12_ && Boolean(_loc2_)))
                                                                  {
                                                                     §§push(§§pop() + §§pop());
                                                                     if(!(_loc12_ && Boolean(_loc2_)))
                                                                     {
                                                                        addr473:
                                                                        _loc2_ = §§pop();
                                                                        if(!(_loc12_ && Boolean(param1)))
                                                                        {
                                                                           addr481:
                                                                        }
                                                                     }
                                                                  }
                                                                  else
                                                                  {
                                                                     addr520:
                                                                     §§push(§§pop() + (§§pop() + _loc7_));
                                                                  }
                                                                  addr521:
                                                                  §§push(§§pop());
                                                                  break;
                                                               }
                                                               §§goto(addr715);
                                                            }
                                                            _loc2_ = §§pop();
                                                            if(!(_loc12_ && Boolean(param1)))
                                                            {
                                                               §§push(_loc4_);
                                                               if(!(_loc12_ && Boolean(param1)))
                                                               {
                                                                  §§push(int(§§pop() + 4));
                                                               }
                                                               _loc4_ = §§pop();
                                                               if(_loc13_ || Boolean(this))
                                                               {
                                                               }
                                                            }
                                                         }
                                                         §§goto(addr715);
                                                      }
                                                      addr522:
                                                      _loc2_ = §§pop();
                                                   }
                                                   addr523:
                                                   §§goto(addr715);
                                                }
                                                this.parseError("Unexpected end of input.  Expecting 4 hex digits after \\u.");
                                                §§goto(addr301);
                                             }
                                             addr261:
                                             §§push(§§pop() + §§pop());
                                             if(_loc13_)
                                             {
                                                addr264:
                                                _loc2_ = §§pop();
                                                if(_loc13_)
                                                {
                                                }
                                                break;
                                             }
                                             §§goto(addr280);
                                             §§goto(addr715);
                                          case 1:
                                             §§push(_loc2_);
                                             if(_loc13_ || Boolean(_loc3_))
                                             {
                                                §§push("\\");
                                                if(!_loc12_)
                                                {
                                                   §§push(§§pop() + §§pop());
                                                   if(_loc13_ || Boolean(this))
                                                   {
                                                      _loc2_ = §§pop();
                                                      if(!_loc13_)
                                                      {
                                                         §§goto(addr277);
                                                      }
                                                   }
                                                   §§goto(addr715);
                                                }
                                                §§goto(addr264);
                                             }
                                             else
                                             {
                                                §§goto(addr258);
                                             }
                                          case 2:
                                             §§push(_loc2_);
                                             if(!(_loc12_ && Boolean(param1)))
                                             {
                                                §§push("\n");
                                                if(_loc13_ || Boolean(_loc3_))
                                                {
                                                   §§push(§§pop() + §§pop());
                                                   if(!_loc12_)
                                                   {
                                                      _loc2_ = §§pop();
                                                      if(_loc13_)
                                                      {
                                                         §§goto(addr253);
                                                      }
                                                      else
                                                      {
                                                         §§goto(addr277);
                                                      }
                                                   }
                                                   §§goto(addr715);
                                                }
                                             }
                                             §§goto(addr258);
                                          case 3:
                                             §§push(_loc2_);
                                             if(_loc13_)
                                             {
                                                §§goto(addr258);
                                             }
                                             else
                                             {
                                                addr270:
                                                §§push("\t");
                                             }
                                             §§goto(addr271);
                                          case 4:
                                             §§goto(addr270);
                                             §§push(_loc2_);
                                          case 5:
                                             §§goto(addr258);
                                             §§push("");
                                          case 6:
                                             §§push(_loc2_);
                                             if(_loc13_ || Boolean(this))
                                             {
                                                §§push("\f");
                                                if(_loc13_ || Boolean(this))
                                                {
                                                   §§push(§§pop() + §§pop());
                                                   if(!_loc12_)
                                                   {
                                                      _loc2_ = §§pop();
                                                      if(_loc12_ && Boolean(_loc3_))
                                                      {
                                                      }
                                                   }
                                                   else
                                                   {
                                                      §§goto(addr473);
                                                   }
                                                   §§goto(addr481);
                                                }
                                                else
                                                {
                                                   addr494:
                                                   §§push(§§pop() + §§pop());
                                                   if(_loc13_ || Boolean(_loc3_))
                                                   {
                                                      _loc2_ = §§pop();
                                                      if(_loc13_ || Boolean(this))
                                                      {
                                                         §§goto(addr510);
                                                      }
                                                   }
                                                   else
                                                   {
                                                      §§goto(addr521);
                                                   }
                                                   §§goto(addr523);
                                                }
                                             }
                                             §§goto(addr522);
                                          case 7:
                                             §§push(_loc2_);
                                             if(_loc12_ && Boolean(param1))
                                             {
                                                addr486:
                                                §§push("\b");
                                                if(!(_loc12_ && Boolean(this)))
                                                {
                                                   §§goto(addr494);
                                                }
                                             }
                                             §§goto(addr457);
                                          case 8:
                                             §§push(_loc2_);
                                             if(!_loc12_)
                                             {
                                                §§goto(addr486);
                                             }
                                             else
                                             {
                                                addr515:
                                                §§push("\\");
                                                if(!_loc12_)
                                                {
                                                   §§goto(addr520);
                                                }
                                             }
                                             §§goto(addr520);
                                          default:
                                             §§push(_loc2_);
                                             if(_loc13_)
                                             {
                                                §§goto(addr515);
                                             }
                                             §§goto(addr522);
                                       }
                                       §§goto(addr731);
                                    }
                                    if(§§pop() < _loc5_)
                                    {
                                       continue;
                                    }
                                    §§goto(addr731);
                                 }
                                 if(§§pop() === _loc11_)
                                 {
                                    if(_loc13_)
                                    {
                                       §§goto(addr666);
                                    }
                                    §§goto(addr709);
                                 }
                                 else
                                 {
                                    §§push("/");
                                    if(_loc13_)
                                    {
                                       §§goto(addr673);
                                    }
                                    §§goto(addr687);
                                 }
                              }
                              §§push(5);
                              if(_loc12_ && Boolean(_loc3_))
                              {
                                 §§goto(addr669);
                              }
                              §§goto(addr709);
                           }
                           §§goto(addr715);
                        }
                        §§push(2);
                        if(!(_loc12_ && Boolean(_loc3_)))
                        {
                           §§goto(addr155);
                        }
                        §§goto(addr176);
                     }
                     addr174:
                     §§goto(addr176);
                     §§push(_loc3_);
                  }
                  _loc4_ = §§pop();
                  if(_loc13_)
                  {
                     §§goto(addr174);
                  }
                  else
                  {
                     §§goto(addr727);
                  }
               }
               break;
            }
            _loc2_ = §§pop();
            §§goto(addr731);
         }
         this.parseError("String contains unescaped control character (0x00-0x1F)");
         §§goto(addr71);
      }
      
      private function skipWhite() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         while(this.isWhiteSpace(this.ch))
         {
            this.nextChar();
            if(_loc1_)
            {
               break;
            }
         }
      }
      
      private function isWhiteSpace(param1:String) : Boolean
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc2_)
         {
            §§push(param1);
            if(!_loc3_)
            {
               §§push(" ");
               if(!_loc3_)
               {
                  §§push(§§pop() == §§pop());
                  if(_loc2_ || _loc3_)
                  {
                     §§push(§§pop());
                     if(_loc2_ || _loc2_)
                     {
                        if(!§§pop())
                        {
                           if(!(_loc3_ && _loc3_))
                           {
                              §§pop();
                              if(_loc2_ || _loc3_)
                              {
                                 addr89:
                                 §§push(param1);
                                 if(!(_loc3_ && Boolean(this)))
                                 {
                                    §§push("\t");
                                    if(_loc3_)
                                    {
                                    }
                                    addr104:
                                    §§push(§§pop() == §§pop());
                                    if(!(_loc3_ && _loc2_))
                                    {
                                       addr112:
                                       §§push(§§pop());
                                       if(_loc3_)
                                       {
                                       }
                                       addr165:
                                       if(§§pop())
                                       {
                                          if(_loc2_ || _loc3_)
                                          {
                                             §§pop();
                                             if(_loc2_ || _loc2_)
                                             {
                                                addr182:
                                                addr181:
                                                §§push(param1.charCodeAt(0) == 160);
                                                if(_loc2_ || _loc3_)
                                                {
                                                }
                                                §§goto(addr211);
                                             }
                                             addr208:
                                             §§push(true);
                                             if(_loc2_)
                                             {
                                                addr211:
                                                return §§pop();
                                             }
                                             §§goto(addr213);
                                          }
                                       }
                                       addr200:
                                       if(§§pop())
                                       {
                                          if(_loc2_ || Boolean(this))
                                          {
                                             §§goto(addr208);
                                          }
                                          §§goto(addr213);
                                       }
                                       addr213:
                                       return §§pop();
                                       §§push(false);
                                    }
                                 }
                                 §§push("\n");
                                 if(!(_loc3_ && Boolean(param1)))
                                 {
                                    §§goto(addr104);
                                 }
                                 addr130:
                                 §§push(§§pop() == §§pop());
                                 if(_loc2_ || Boolean(param1))
                                 {
                                 }
                                 addr156:
                                 §§push(!§§pop());
                                 if(_loc2_ || Boolean(param1))
                                 {
                                    addr164:
                                    §§goto(addr165);
                                    §§push(§§pop());
                                 }
                                 §§goto(addr213);
                              }
                              addr126:
                              §§push(param1);
                              if(_loc3_)
                              {
                              }
                              §§goto(addr182);
                           }
                           addr138:
                           if(§§pop())
                           {
                              if(!_loc3_)
                              {
                                 addr141:
                                 §§push(true);
                                 if(!_loc2_)
                                 {
                                    §§goto(addr156);
                                 }
                              }
                              §§goto(addr181);
                           }
                           §§goto(addr164);
                        }
                        addr72:
                        §§push(§§pop());
                        if(_loc2_ || Boolean(param1))
                        {
                           if(!§§pop())
                           {
                              if(_loc2_)
                              {
                                 §§pop();
                                 if(!_loc3_)
                                 {
                                    §§push(param1);
                                    if(!_loc3_)
                                    {
                                       §§goto(addr89);
                                    }
                                    §§goto(addr182);
                                 }
                                 §§goto(addr126);
                              }
                              §§goto(addr213);
                           }
                        }
                        §§goto(addr112);
                     }
                     if(!§§pop())
                     {
                        if(_loc2_)
                        {
                           §§pop();
                           if(!(_loc3_ && Boolean(param1)))
                           {
                              §§goto(addr126);
                           }
                           §§goto(addr141);
                        }
                        §§goto(addr200);
                     }
                     §§goto(addr138);
                  }
                  return §§pop();
               }
               §§push(§§pop() == §§pop());
               if(_loc2_)
               {
                  §§goto(addr72);
               }
               §§goto(addr89);
            }
            §§goto(addr130);
            §§push("\r");
         }
         §§push(this.strict);
         if(_loc2_)
         {
            §§goto(addr89);
         }
         §§goto(addr164);
      }
      
      public function parseError(param1:String) : void
      {
         throw new JSONParseError(param1,this.loc,this.jsonString);
      }
      
      private function readString() : JSONToken
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         §§push(this.loc);
         if(!(_loc6_ && _loc3_))
         {
            §§push(§§pop());
         }
         var _loc1_:* = §§pop();
         loop0:
         while(true)
         {
            §§push(int(this.jsonString.indexOf("\"",_loc1_)));
            if(!(_loc6_ && Boolean(this)))
            {
               _loc1_ = §§pop();
               if(_loc6_ && _loc3_)
               {
                  continue;
               }
               §§push(_loc1_);
               if(_loc5_ || _loc3_)
               {
               }
               addr66:
               _loc3_ = §§pop();
               _loc4_ = _loc1_ - 1;
               if(!(_loc6_ && _loc2_))
               {
                  while(true)
                  {
                     if(this.jsonString.charAt(_loc4_) != "\\")
                     {
                        if(_loc5_ || Boolean(this))
                        {
                        }
                        addr120:
                        continue loop0;
                     }
                     §§push(_loc3_ + 1);
                     if(!_loc5_)
                     {
                        break;
                     }
                     _loc3_ = §§pop();
                     _loc4_--;
                  }
                  addr114:
                  if(§§pop() == 0)
                  {
                     if(!_loc6_)
                     {
                        break;
                     }
                  }
                  else
                  {
                     _loc1_++;
                  }
                  §§goto(addr120);
               }
               §§goto(addr114);
               §§push(_loc3_ % 2);
            }
            if(§§pop() < 0)
            {
               this.parseError("Unterminated string literal");
               continue;
            }
            if(!_loc5_)
            {
               continue;
            }
            §§goto(addr66);
            §§push(0);
         }
         var _loc2_:JSONToken = new JSONToken();
         if(_loc5_ || _loc1_)
         {
            _loc2_.type = JSONTokenType.STRING;
            if(_loc6_ && Boolean(this))
            {
            }
            §§goto(addr186);
         }
         _loc2_.value = this.unescapeString(this.jsonString.substr(this.loc,_loc1_ - this.loc));
         if(!(_loc6_ && _loc3_))
         {
            this.loc = _loc1_ + 1;
            if(!(_loc6_ && Boolean(this)))
            {
               §§goto(addr186);
            }
         }
         addr186:
         this.nextChar();
         return _loc2_;
      }
      
      private function nextChar() : String
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         §§push(this);
         §§push(this.jsonString);
         var _loc1_:*;
         §§push((_loc1_ = this).loc);
         if(!_loc3_)
         {
            §§push(§§pop());
            if(!(_loc3_ && _loc3_))
            {
               §§push(§§pop() + 1);
            }
            var _loc2_:* = §§pop();
            if(_loc4_ || _loc2_)
            {
               _loc1_.loc = _loc2_;
            }
         }
         return §§pop().ch = §§pop().charAt(§§pop());
      }
      
      private function skipIgnored() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:* = 0;
         do
         {
            §§push(this.loc);
            if(!(_loc3_ && _loc3_))
            {
               §§push(§§pop());
               if(!(_loc3_ && Boolean(this)))
               {
                  _loc1_ = §§pop();
                  if(_loc2_)
                  {
                     this.skipWhite();
                     if(!(_loc3_ && _loc3_))
                     {
                        this.skipComments();
                        if(!_loc2_)
                        {
                           break;
                        }
                     }
                  }
                  §§push(_loc1_);
               }
            }
         }
         while(§§pop() != this.loc);
         
      }
      
      private function isHexDigit(param1:String) : Boolean
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            §§push(this.isDigit(param1));
            if(!(_loc2_ && _loc3_))
            {
               §§push(§§pop());
               if(!_loc2_)
               {
                  §§push(§§pop());
                  if(_loc3_)
                  {
                     if(!§§pop())
                     {
                        if(_loc3_)
                        {
                           §§pop();
                           addr78:
                           if(!(_loc2_ && _loc3_))
                           {
                              §§push(param1);
                              if(_loc3_)
                              {
                                 §§push("A");
                                 if(_loc3_)
                                 {
                                    §§push(§§pop() >= §§pop());
                                    if(_loc3_)
                                    {
                                    }
                                 }
                                 addr155:
                                 return §§pop() <= §§pop();
                                 addr154:
                              }
                              addr153:
                              §§goto(addr154);
                              §§push("f");
                           }
                           §§push(param1);
                           if(_loc3_ || Boolean(this))
                           {
                              §§push("F");
                              if(_loc3_)
                              {
                                 §§push(§§pop() <= §§pop());
                                 if(_loc2_ && Boolean(this))
                                 {
                                 }
                                 addr113:
                                 §§pop();
                                 if(_loc3_ || Boolean(this))
                                 {
                                    addr121:
                                    §§push(param1);
                                    if(_loc3_ || Boolean(this))
                                    {
                                       §§push("a");
                                       if(_loc3_)
                                       {
                                          §§push(§§pop() >= §§pop());
                                          if(!_loc2_)
                                          {
                                             addr143:
                                             if(§§pop())
                                             {
                                                if(_loc2_ && Boolean(param1))
                                                {
                                                }
                                             }
                                          }
                                          §§goto(addr155);
                                       }
                                    }
                                 }
                              }
                              §§goto(addr155);
                           }
                           §§goto(addr153);
                        }
                        addr75:
                        §§pop();
                        if(_loc3_)
                        {
                           §§goto(addr78);
                        }
                        §§goto(addr121);
                     }
                     addr97:
                     §§push(§§pop());
                     if(_loc2_ && _loc3_)
                     {
                     }
                     §§goto(addr143);
                  }
                  if(!§§pop())
                  {
                     if(_loc3_ || _loc3_)
                     {
                        §§goto(addr113);
                     }
                  }
                  §§goto(addr155);
               }
               §§pop();
            }
            §§push(§§pop());
            if(_loc3_ || Boolean(param1))
            {
               if(§§pop())
               {
                  if(_loc3_)
                  {
                     §§goto(addr75);
                  }
                  §§goto(addr113);
               }
               §§goto(addr97);
            }
            §§goto(addr143);
         }
         §§goto(addr153);
         §§push(param1);
      }
      
      public function getNextToken() : JSONToken
      {
         var _loc7_:Boolean = false;
         var _loc8_:Boolean = true;
         var _loc2_:* = null;
         var _loc3_:* = null;
         var _loc4_:* = null;
         var _loc5_:* = null;
         var _loc1_:JSONToken = new JSONToken();
         if(_loc8_)
         {
            this.skipIgnored();
         }
         §§push(this.ch);
         loop0:
         while(true)
         {
            var _loc6_:* = §§pop();
            if(!(_loc7_ && Boolean(_loc1_)))
            {
               §§push("{");
               if(_loc8_ || Boolean(_loc1_))
               {
                  §§push(_loc6_);
                  if(_loc8_ || Boolean(_loc2_))
                  {
                     if(§§pop() === §§pop())
                     {
                        if(!(_loc7_ && Boolean(this)))
                        {
                           §§push(0);
                           if(!_loc8_)
                           {
                              addr952:
                           }
                        }
                     }
                     else
                     {
                        §§push("}");
                        if(_loc7_)
                        {
                        }
                        addr909:
                        §§push(_loc6_);
                        if(_loc8_ || Boolean(this))
                        {
                           if(§§pop() === §§pop())
                           {
                              if(_loc8_ || Boolean(_loc3_))
                              {
                                 addr925:
                                 §§push(9);
                                 if(_loc7_ && Boolean(_loc1_))
                                 {
                                    §§goto(addr952);
                                 }
                                 else
                                 {
                                    addr940:
                                 }
                              }
                           }
                           else
                           {
                              addr942:
                              §§push("\"");
                              §§push(_loc6_);
                           }
                           addr944:
                           §§push(10);
                           if(!(_loc7_ && Boolean(_loc1_)))
                           {
                              §§goto(addr952);
                           }
                        }
                        addr943:
                        if(§§pop() === §§pop())
                        {
                           §§goto(addr944);
                        }
                        else
                        {
                           §§push(11);
                        }
                     }
                     addr957:
                     switch(§§pop())
                     {
                        case 0:
                           _loc1_.type = JSONTokenType.LEFT_BRACE;
                           if(!_loc7_)
                           {
                              _loc1_.value = "{";
                              if(_loc7_)
                              {
                                 addr86:
                                 _loc1_.value = "[";
                                 if(_loc8_ || Boolean(_loc2_))
                                 {
                                    this.nextChar();
                                    if(!(_loc7_ && Boolean(_loc2_)))
                                    {
                                       break loop0;
                                    }
                                    addr570:
                                    this.nextChar();
                                    if(_loc7_ && Boolean(this))
                                    {
                                    }
                                    break;
                                 }
                                 addr113:
                                 _loc1_.value = "]";
                                 if(_loc8_ || Boolean(this))
                                 {
                                    this.nextChar();
                                    if(!_loc7_)
                                    {
                                       break loop0;
                                    }
                                    addr278:
                                    _loc1_.value = true;
                                    if(_loc8_)
                                    {
                                       addr283:
                                       this.nextChar();
                                       if(_loc8_)
                                       {
                                          addr297:
                                          break loop0;
                                       }
                                       addr559:
                                       _loc1_.type = JSONTokenType.NAN;
                                       if(_loc7_)
                                       {
                                       }
                                       §§goto(addr570);
                                    }
                                    else
                                    {
                                       addr351:
                                       §§push(_loc3_);
                                       if(_loc8_ || Boolean(_loc2_))
                                       {
                                          §§push("false");
                                          if(!_loc8_)
                                          {
                                             addr458:
                                             if(§§pop() == §§pop())
                                             {
                                                if(!(_loc7_ && Boolean(this)))
                                                {
                                                   §§goto(addr466);
                                                }
                                                break;
                                             }
                                             §§push(this);
                                             §§push("Expecting \'null\' but found ");
                                             if(_loc8_)
                                             {
                                                §§push(§§pop() + _loc4_);
                                             }
                                             §§pop().parseError(§§pop());
                                             if(_loc8_ || Boolean(_loc2_))
                                             {
                                             }
                                             break loop0;
                                          }
                                          addr362:
                                          if(§§pop() == §§pop())
                                          {
                                             if(!_loc7_)
                                             {
                                                _loc1_.type = JSONTokenType.FALSE;
                                                if(_loc8_ || Boolean(_loc2_))
                                                {
                                                   addr376:
                                                   _loc1_.value = false;
                                                   if(!(_loc7_ && Boolean(_loc2_)))
                                                   {
                                                      addr386:
                                                      this.nextChar();
                                                      if(!_loc8_)
                                                      {
                                                         addr466:
                                                         _loc1_.type = JSONTokenType.NULL;
                                                         if(!(_loc7_ && Boolean(this)))
                                                         {
                                                            _loc1_.value = null;
                                                            if(_loc8_)
                                                            {
                                                               this.nextChar();
                                                               if(_loc7_)
                                                               {
                                                                  §§goto(addr559);
                                                               }
                                                            }
                                                            break loop0;
                                                         }
                                                      }
                                                   }
                                                   break;
                                                }
                                             }
                                          }
                                          else
                                          {
                                             §§push(this);
                                             §§push("Expecting \'false\' but found ");
                                             if(!_loc7_)
                                             {
                                                §§push(§§pop() + _loc3_);
                                             }
                                             §§pop().parseError(§§pop());
                                             if(_loc8_)
                                             {
                                             }
                                          }
                                          addr508:
                                          break loop0;
                                       }
                                       addr439:
                                       §§push(§§pop());
                                       if(_loc8_ || Boolean(_loc2_))
                                       {
                                          _loc4_ = §§pop();
                                          if(_loc7_ && Boolean(_loc3_))
                                          {
                                             continue;
                                          }
                                          addr455:
                                          §§push("null");
                                          if(!_loc7_)
                                          {
                                             §§goto(addr458);
                                          }
                                       }
                                       else
                                       {
                                          addr542:
                                          _loc5_ = §§pop();
                                          if(!(_loc8_ || Boolean(_loc2_)))
                                          {
                                             continue;
                                          }
                                          addr550:
                                          §§push("NaN");
                                       }
                                       if(§§pop() != §§pop())
                                       {
                                          §§push(this);
                                          §§push("Expecting \'NaN\' but found ");
                                          if(_loc8_ || Boolean(_loc3_))
                                          {
                                             §§push(§§pop() + _loc5_);
                                          }
                                          §§pop().parseError(§§pop());
                                          if(!(_loc7_ && Boolean(this)))
                                          {
                                             break;
                                          }
                                          break loop0;
                                       }
                                       if(!(_loc7_ && Boolean(_loc3_)))
                                       {
                                          §§goto(addr559);
                                       }
                                    }
                                 }
                                 §§goto(addr508);
                                 break;
                              }
                              this.nextChar();
                              if(!_loc7_)
                              {
                                 break loop0;
                              }
                              addr400:
                              break loop0;
                           }
                           addr64:
                           _loc1_.value = "}";
                           if(!_loc8_)
                           {
                              addr181:
                              break loop0;
                           }
                           this.nextChar();
                           if(!(_loc7_ && Boolean(_loc3_)))
                           {
                              break loop0;
                           }
                           addr565:
                           _loc1_.value = NaN;
                           if(!_loc7_)
                           {
                              §§goto(addr570);
                           }
                           break;
                        case 1:
                           _loc1_.type = JSONTokenType.RIGHT_BRACE;
                           if(!(_loc7_ && Boolean(this)))
                           {
                              §§goto(addr64);
                           }
                           §§goto(addr565);
                        case 2:
                           _loc1_.type = JSONTokenType.LEFT_BRACKET;
                           if(!_loc7_)
                           {
                              §§goto(addr86);
                           }
                           §§goto(addr113);
                        case 3:
                           _loc1_.type = JSONTokenType.RIGHT_BRACKET;
                           if(!_loc7_)
                           {
                              §§goto(addr113);
                           }
                           §§goto(addr351);
                        case 4:
                           _loc1_.type = JSONTokenType.COMMA;
                           if(_loc8_)
                           {
                              _loc1_.value = ",";
                              if(_loc8_ || Boolean(_loc2_))
                              {
                                 this.nextChar();
                                 if(_loc7_ && Boolean(_loc3_))
                                 {
                                    break;
                                 }
                              }
                              break loop0;
                           }
                           §§goto(addr181);
                           break;
                        case 5:
                           _loc1_.type = JSONTokenType.COLON;
                           if(!_loc7_)
                           {
                              _loc1_.value = ":";
                              if(!(_loc7_ && Boolean(_loc2_)))
                              {
                                 this.nextChar();
                                 if(!(_loc7_ && Boolean(this)))
                                 {
                                    §§goto(addr181);
                                 }
                                 else
                                 {
                                    §§goto(addr386);
                                 }
                              }
                              else
                              {
                                 addr267:
                                 _loc1_.type = JSONTokenType.TRUE;
                                 if(_loc8_ || Boolean(_loc3_))
                                 {
                                    §§goto(addr278);
                                 }
                              }
                              §§goto(addr565);
                           }
                           §§goto(addr283);
                        case 6:
                           §§push("t");
                           if(!_loc7_)
                           {
                              §§push(this.nextChar());
                              if(!(_loc7_ && Boolean(_loc3_)))
                              {
                                 §§push(§§pop() + §§pop());
                                 if(!(_loc7_ && Boolean(_loc3_)))
                                 {
                                    §§push(this.nextChar());
                                    if(_loc8_ || Boolean(_loc2_))
                                    {
                                       §§push(§§pop() + §§pop());
                                       if(!(_loc7_ && Boolean(_loc1_)))
                                       {
                                          §§push(this.nextChar());
                                          if(_loc8_ || Boolean(_loc2_))
                                          {
                                             §§push(§§pop() + §§pop());
                                             if(!_loc7_)
                                             {
                                                §§push(§§pop());
                                                if(!(_loc7_ && Boolean(_loc2_)))
                                                {
                                                   _loc2_ = §§pop();
                                                   if(!(_loc7_ && Boolean(_loc2_)))
                                                   {
                                                      §§push(_loc2_);
                                                      if(!_loc7_)
                                                      {
                                                         §§push("true");
                                                         if(!(_loc7_ && Boolean(_loc1_)))
                                                         {
                                                            if(§§pop() == §§pop())
                                                            {
                                                               if(!(_loc7_ && Boolean(this)))
                                                               {
                                                                  §§goto(addr267);
                                                               }
                                                               §§goto(addr400);
                                                            }
                                                            else
                                                            {
                                                               §§push(this);
                                                               §§push("Expecting \'true\' but found ");
                                                               if(_loc8_)
                                                               {
                                                                  §§push(§§pop() + _loc2_);
                                                               }
                                                               §§pop().parseError(§§pop());
                                                               if(!_loc7_)
                                                               {
                                                                  §§goto(addr297);
                                                               }
                                                            }
                                                            §§goto(addr376);
                                                         }
                                                         §§goto(addr362);
                                                      }
                                                      §§goto(addr559);
                                                   }
                                                   §§goto(addr466);
                                                }
                                                addr348:
                                                _loc3_ = §§pop();
                                                if(_loc8_)
                                                {
                                                   §§goto(addr351);
                                                }
                                                §§goto(addr559);
                                             }
                                             §§goto(addr455);
                                          }
                                          else
                                          {
                                             addr318:
                                             §§push(§§pop() + §§pop());
                                             if(_loc8_ || Boolean(_loc2_))
                                             {
                                                §§push(this.nextChar());
                                                if(!_loc7_)
                                                {
                                                   §§push(§§pop() + §§pop());
                                                   if(_loc8_)
                                                   {
                                                      §§push(this.nextChar());
                                                      if(!_loc7_)
                                                      {
                                                         §§push(§§pop() + §§pop());
                                                         if(_loc8_ || Boolean(this))
                                                         {
                                                         }
                                                         §§goto(addr550);
                                                      }
                                                      else
                                                      {
                                                         addr409:
                                                         §§push(§§pop() + §§pop());
                                                         if(_loc8_)
                                                         {
                                                            addr412:
                                                            §§push(this.nextChar());
                                                            if(_loc7_ && Boolean(_loc2_))
                                                            {
                                                            }
                                                            addr428:
                                                            §§push(§§pop() + §§pop());
                                                            if(_loc8_)
                                                            {
                                                            }
                                                            §§goto(addr550);
                                                         }
                                                      }
                                                   }
                                                }
                                                addr537:
                                                §§push(§§pop() + §§pop());
                                             }
                                          }
                                          §§push(§§pop());
                                          if(!_loc7_)
                                          {
                                             §§goto(addr348);
                                          }
                                          §§goto(addr455);
                                       }
                                       addr424:
                                       §§push(this.nextChar());
                                       if(!_loc7_)
                                       {
                                          §§goto(addr428);
                                       }
                                       else
                                       {
                                          addr527:
                                          §§push(§§pop() + §§pop());
                                          if(_loc8_ || Boolean(this))
                                          {
                                          }
                                       }
                                    }
                                    else
                                    {
                                       addr311:
                                       §§push(§§pop() + §§pop());
                                       if(_loc8_)
                                       {
                                          §§push(this.nextChar());
                                          if(_loc8_)
                                          {
                                             §§goto(addr318);
                                          }
                                          §§goto(addr537);
                                       }
                                    }
                                    addr535:
                                    §§goto(addr537);
                                    §§push(this.nextChar());
                                 }
                                 §§push(§§pop());
                                 if(!_loc7_)
                                 {
                                    §§goto(addr542);
                                    §§push(§§pop());
                                 }
                                 §§goto(addr550);
                              }
                              addr421:
                              §§push(§§pop() + §§pop());
                              if(!_loc7_)
                              {
                                 §§goto(addr424);
                              }
                           }
                           §§push(§§pop());
                           if(!(_loc7_ && Boolean(this)))
                           {
                              §§goto(addr439);
                              break;
                           }
                           continue;
                        case 7:
                           §§push("f");
                           if(!_loc7_)
                           {
                              §§push(this.nextChar());
                              if(_loc8_ || Boolean(_loc3_))
                              {
                                 §§goto(addr311);
                              }
                              §§goto(addr421);
                           }
                           else
                           {
                              addr518:
                              §§push(this.nextChar());
                              if(!(_loc7_ && Boolean(_loc3_)))
                              {
                                 §§goto(addr527);
                              }
                           }
                           §§goto(addr537);
                        case 8:
                           §§push("n");
                           if(!_loc7_)
                           {
                              §§push(this.nextChar());
                              if(_loc8_)
                              {
                                 §§goto(addr409);
                              }
                              §§goto(addr527);
                           }
                           §§goto(addr412);
                        case 9:
                           §§push("N");
                           if(!(_loc7_ && Boolean(_loc3_)))
                           {
                              §§goto(addr518);
                           }
                           §§goto(addr535);
                        case 10:
                           _loc1_ = this.readString();
                           if(!(_loc7_ && Boolean(_loc1_)))
                           {
                              break loop0;
                           }
                           addr667:
                           return null;
                           break;
                        default:
                           §§push(this.isDigit(this.ch));
                           if(!_loc7_)
                           {
                              §§push(§§pop());
                              if(_loc8_ || Boolean(this))
                              {
                              }
                              addr648:
                              if(§§pop())
                              {
                                 if(!_loc7_)
                                 {
                                    addr651:
                                    _loc1_ = this.readNumber();
                                 }
                              }
                              else
                              {
                                 addr659:
                                 if(this.ch == "")
                                 {
                                    if(!(_loc7_ && Boolean(_loc2_)))
                                    {
                                       §§goto(addr667);
                                    }
                                 }
                                 else
                                 {
                                    §§push(this);
                                    §§push("Unexpected ");
                                    if(!(_loc7_ && Boolean(this)))
                                    {
                                       §§push(§§pop() + this.ch);
                                       if(_loc8_ || Boolean(_loc1_))
                                       {
                                          §§push(§§pop() + " encountered");
                                       }
                                    }
                                    §§pop().parseError(§§pop());
                                 }
                              }
                              break loop0;
                           }
                           if(!§§pop())
                           {
                              if(!_loc7_)
                              {
                                 §§pop();
                                 if(!_loc7_)
                                 {
                                    §§push(this.ch);
                                    if(_loc8_ || Boolean(_loc2_))
                                    {
                                       §§push("-");
                                       if(_loc8_)
                                       {
                                          §§push(§§pop() == §§pop());
                                       }
                                    }
                                    §§goto(addr659);
                                 }
                                 §§goto(addr651);
                              }
                           }
                           §§goto(addr648);
                     }
                     break;
                  }
                  addr771:
                  if(§§pop() === §§pop())
                  {
                     if(_loc7_)
                     {
                        addr820:
                        §§push(4);
                        if(!(_loc8_ || Boolean(this)))
                        {
                           addr877:
                        }
                     }
                  }
                  else
                  {
                     §§push("]");
                     if(!(_loc7_ && Boolean(_loc3_)))
                     {
                        addr791:
                        §§push(_loc6_);
                        if(_loc8_)
                        {
                           addr794:
                           if(§§pop() === §§pop())
                           {
                              if(!_loc7_)
                              {
                                 §§push(3);
                                 if(_loc8_ || Boolean(_loc3_))
                                 {
                                 }
                              }
                              else
                              {
                                 addr843:
                                 §§push(5);
                                 if(_loc8_)
                                 {
                                 }
                              }
                              §§goto(addr952);
                           }
                           else
                           {
                              §§push(",");
                              if(_loc8_)
                              {
                                 §§push(_loc6_);
                                 if(_loc8_ || Boolean(_loc1_))
                                 {
                                    if(§§pop() === §§pop())
                                    {
                                       if(!_loc7_)
                                       {
                                          §§goto(addr820);
                                       }
                                    }
                                    else
                                    {
                                       §§push(":");
                                       if(_loc8_ || Boolean(_loc1_))
                                       {
                                       }
                                       addr868:
                                       §§push(_loc6_);
                                       if(!_loc7_)
                                       {
                                          if(§§pop() === §§pop())
                                          {
                                             if(_loc8_)
                                             {
                                                addr874:
                                                §§push(7);
                                                if(!_loc7_)
                                                {
                                                   §§goto(addr877);
                                                }
                                             }
                                             else
                                             {
                                                addr897:
                                                §§push(8);
                                                if(_loc7_ && Boolean(_loc1_))
                                                {
                                                   §§goto(addr940);
                                                }
                                             }
                                             addr905:
                                          }
                                          else
                                          {
                                             §§push("n");
                                             if(_loc8_)
                                             {
                                                §§push(_loc6_);
                                                if(_loc8_ || Boolean(_loc3_))
                                                {
                                                }
                                                §§goto(addr943);
                                             }
                                             §§goto(addr942);
                                          }
                                       }
                                    }
                                    §§goto(addr944);
                                 }
                                 addr840:
                                 if(§§pop() === §§pop())
                                 {
                                    if(!_loc7_)
                                    {
                                       §§goto(addr843);
                                    }
                                    else
                                    {
                                       §§goto(addr897);
                                    }
                                 }
                                 else
                                 {
                                    §§push("t");
                                    if(_loc8_)
                                    {
                                    }
                                    §§goto(addr868);
                                 }
                              }
                              §§push(_loc6_);
                              if(!_loc7_)
                              {
                                 §§goto(addr840);
                              }
                              addr853:
                              if(§§pop() === §§pop())
                              {
                                 if(!_loc7_)
                                 {
                                    §§push(6);
                                    if(_loc8_)
                                    {
                                    }
                                 }
                                 else
                                 {
                                    §§goto(addr925);
                                 }
                                 §§goto(addr940);
                              }
                              else
                              {
                                 §§push("f");
                                 if(_loc8_ || Boolean(_loc3_))
                                 {
                                    §§goto(addr868);
                                 }
                                 §§goto(addr909);
                              }
                           }
                        }
                        if(§§pop() === §§pop())
                        {
                           if(_loc8_ || Boolean(_loc2_))
                           {
                              §§goto(addr897);
                           }
                        }
                        else
                        {
                           §§push("N");
                           if(_loc8_)
                           {
                              §§goto(addr909);
                           }
                           §§goto(addr942);
                        }
                        §§goto(addr944);
                     }
                     §§push(_loc6_);
                     if(_loc8_)
                     {
                        §§goto(addr853);
                     }
                     §§goto(addr909);
                  }
                  §§goto(addr957);
               }
               §§push(_loc6_);
               if(_loc8_ || Boolean(_loc2_))
               {
                  if(§§pop() === §§pop())
                  {
                     if(!_loc7_)
                     {
                        §§push(1);
                        if(_loc7_ && Boolean(_loc2_))
                        {
                        }
                     }
                     else
                     {
                        §§goto(addr874);
                     }
                     §§goto(addr877);
                  }
                  else
                  {
                     §§push("[");
                     if(_loc8_ || Boolean(this))
                     {
                        §§push(_loc6_);
                        if(_loc8_ || Boolean(_loc1_))
                        {
                           §§goto(addr771);
                        }
                        §§goto(addr840);
                     }
                     §§goto(addr791);
                  }
               }
               §§goto(addr794);
            }
            §§push(2);
            if(_loc7_ && Boolean(_loc1_))
            {
               §§goto(addr905);
            }
            §§goto(addr957);
         }
         return _loc1_;
      }
   }
}

