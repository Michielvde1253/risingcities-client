package com.adobe.serialization.json
{
   public class JSONDecoder
   {
      private var strict:Boolean;
      
      private var value:*;
      
      private var tokenizer:JSONTokenizer;
      
      private var token:JSONToken;
      
      public function JSONDecoder(param1:String, param2:Boolean)
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_ || Boolean(this))
         {
            super();
            if(!_loc3_)
            {
               this.strict = param2;
               if(_loc4_ || Boolean(param1))
               {
                  this.tokenizer = new JSONTokenizer(param1,param2);
                  if(!(_loc3_ && _loc3_))
                  {
                     this.nextToken();
                     if(_loc3_ && Boolean(param1))
                     {
                     }
                  }
                  this.value = this.parseValue();
                  if(!(_loc3_ && Boolean(this)))
                  {
                     §§push(param2);
                     if(_loc4_)
                     {
                        §§push(§§pop());
                        if(_loc3_ && param2)
                        {
                        }
                        addr111:
                        if(!§§pop())
                        {
                           if(!(_loc3_ && param2))
                           {
                              addr120:
                              this.tokenizer.parseError("Unexpected characters left in input stream");
                           }
                        }
                     }
                     if(§§pop())
                     {
                        if(!_loc3_)
                        {
                           §§pop();
                           if(!_loc3_)
                           {
                              §§push(this.nextToken() == null);
                              if(_loc3_ && _loc3_)
                              {
                              }
                           }
                           §§goto(addr120);
                        }
                     }
                     §§goto(addr111);
                  }
               }
            }
         }
      }
      
      private function nextToken() : JSONToken
      {
         return this.token = this.tokenizer.getNextToken();
      }
      
      private function parseObject() : Object
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:String = null;
         var _loc1_:Object = new Object();
         if(_loc3_ || _loc3_)
         {
            this.nextToken();
            if(_loc3_)
            {
               §§push(this.token);
               if(_loc3_)
               {
                  §§push(§§pop().type);
                  if(_loc3_ || Boolean(this))
                  {
                     §§push(JSONTokenType.RIGHT_BRACE);
                     if(!(_loc4_ && Boolean(this)))
                     {
                        if(§§pop() == §§pop())
                        {
                           if(_loc3_)
                           {
                              return _loc1_;
                           }
                        }
                        else
                        {
                           §§push(this.strict);
                           if(_loc3_ || Boolean(_loc2_))
                           {
                              §§push(!§§pop());
                              if(_loc3_)
                              {
                                 if(§§pop())
                                 {
                                    if(_loc4_)
                                    {
                                    }
                                 }
                                 addr95:
                                 if(§§pop())
                                 {
                                    if(!(_loc4_ && _loc3_))
                                    {
                                       this.nextToken();
                                       if(_loc4_ && _loc3_)
                                       {
                                       }
                                    }
                                 }
                              }
                           }
                           §§pop();
                           if(!_loc4_)
                           {
                              §§push(this.token);
                              if(!_loc4_)
                              {
                                 §§push(§§pop().type);
                                 if(_loc4_)
                                 {
                                 }
                                 addr115:
                                 §§push(JSONTokenType.RIGHT_BRACE);
                              }
                           }
                        }
                        §§goto(addr120);
                     }
                     addr117:
                     if(§§pop() == §§pop())
                     {
                        if(!_loc4_)
                        {
                           addr120:
                           return _loc1_;
                        }
                     }
                     else
                     {
                        §§push(this.tokenizer);
                        §§push("Leading commas are not supported.  Expecting \'}\' but found ");
                        if(_loc3_)
                        {
                           §§push(§§pop() + this.token.value);
                        }
                        §§pop().parseError(§§pop());
                     }
                  }
                  §§push(JSONTokenType.COMMA);
                  if(!_loc4_)
                  {
                     §§goto(addr95);
                     §§push(§§pop() == §§pop());
                  }
                  §§goto(addr117);
               }
               addr114:
               §§goto(addr115);
               §§push(§§pop().type);
            }
            §§goto(addr114);
            §§push(this.token);
         }
         while(true)
         {
            §§push(this.token);
            if(!_loc4_)
            {
               §§push(§§pop().type);
               if(_loc3_ || _loc3_)
               {
                  §§push(JSONTokenType.STRING);
                  if(_loc3_)
                  {
                     if(§§pop() == §§pop())
                     {
                        if(_loc3_)
                        {
                           _loc2_ = String(this.token.value);
                           if(!(_loc4_ && Boolean(_loc1_)))
                           {
                              this.nextToken();
                              if(_loc4_)
                              {
                              }
                           }
                           §§push(this.token);
                           if(_loc3_)
                           {
                              §§push(§§pop().type);
                              if(!(_loc4_ && Boolean(this)))
                              {
                                 §§push(JSONTokenType.COLON);
                                 if(!_loc4_)
                                 {
                                    if(§§pop() != §§pop())
                                    {
                                       addr397:
                                       §§push(this.tokenizer);
                                       if(_loc3_ || Boolean(this))
                                       {
                                          addr393:
                                          §§push("Expecting : but found ");
                                          if(!_loc4_)
                                          {
                                             addr359:
                                             §§push(this.token);
                                             if(_loc3_ || Boolean(this))
                                             {
                                                addr368:
                                                §§push(§§pop() + §§pop().value);
                                                if(_loc3_ || Boolean(_loc1_))
                                                {
                                                   addr384:
                                                   §§pop().parseError(§§pop());
                                                   if(!_loc3_)
                                                   {
                                                      continue;
                                                   }
                                                   §§goto(addr387);
                                                }
                                             }
                                             addr395:
                                             §§push(§§pop() + §§pop().value);
                                          }
                                          §§goto(addr395);
                                          §§push(this.token);
                                       }
                                       §§pop().parseError(§§pop());
                                       continue;
                                    }
                                    if(_loc3_)
                                    {
                                       this.nextToken();
                                       if(_loc3_ || Boolean(this))
                                       {
                                          _loc1_[_loc2_] = this.parseValue();
                                          if(!_loc4_)
                                          {
                                             this.nextToken();
                                             if(!_loc4_)
                                             {
                                                §§push(this.token);
                                                if(_loc3_ || Boolean(_loc2_))
                                                {
                                                   §§push(§§pop().type);
                                                   if(_loc3_)
                                                   {
                                                      §§push(JSONTokenType.RIGHT_BRACE);
                                                      if(!(_loc4_ && _loc3_))
                                                      {
                                                         if(§§pop() == §§pop())
                                                         {
                                                            if(!(_loc4_ && _loc3_))
                                                            {
                                                               return _loc1_;
                                                            }
                                                         }
                                                         addr387:
                                                         continue;
                                                      }
                                                      addr300:
                                                      if(§§pop() == §§pop())
                                                      {
                                                         if(!(_loc4_ && Boolean(_loc2_)))
                                                         {
                                                            break;
                                                         }
                                                      }
                                                      addr346:
                                                      §§goto(addr387);
                                                   }
                                                }
                                             }
                                             break;
                                          }
                                          addr312:
                                          §§goto(addr346);
                                       }
                                       addr295:
                                       §§push(this.token);
                                    }
                                    §§push(this.token);
                                    if(_loc3_)
                                    {
                                    }
                                 }
                              }
                              addr298:
                              §§goto(addr300);
                              §§push(JSONTokenType.RIGHT_BRACE);
                           }
                           §§push(§§pop().type);
                           if(_loc3_)
                           {
                           }
                           §§goto(addr298);
                        }
                        addr285:
                        if(!this.strict)
                        {
                           if(_loc4_ && _loc3_)
                           {
                              continue;
                           }
                           §§goto(addr295);
                        }
                        §§goto(addr312);
                     }
                     else
                     {
                        §§push(this.tokenizer);
                     }
                     addr390:
                     §§push("Expecting string but found ");
                     if(_loc3_)
                     {
                        §§goto(addr393);
                     }
                     §§goto(addr397);
                  }
                  addr273:
                  if(§§pop() == §§pop())
                  {
                     if(!_loc4_)
                     {
                        this.nextToken();
                        if(!(_loc4_ && Boolean(this)))
                        {
                           §§goto(addr285);
                        }
                        break;
                     }
                  }
                  else
                  {
                     §§push(this.tokenizer);
                     if(_loc3_ || _loc3_)
                     {
                        §§push("Expecting } or , but found ");
                        if(!(_loc4_ && Boolean(this)))
                        {
                           §§push(this.token);
                           if(_loc3_)
                           {
                              §§push(§§pop() + §§pop().value);
                              if(!(_loc4_ && Boolean(this)))
                              {
                                 §§pop().parseError(§§pop());
                                 if(_loc3_)
                                 {
                                    §§goto(addr300);
                                 }
                              }
                              else
                              {
                                 §§goto(addr359);
                              }
                           }
                           §§goto(addr368);
                        }
                        §§goto(addr384);
                     }
                     else
                     {
                        §§goto(addr390);
                     }
                  }
                  §§goto(addr387);
               }
               §§push(JSONTokenType.COMMA);
               if(_loc3_)
               {
                  §§goto(addr273);
               }
               §§goto(addr300);
            }
            §§goto(addr298);
         }
         return _loc1_;
      }
      
      private function parseArray() : Array
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Array = new Array();
         if(_loc3_ || Boolean(_loc1_))
         {
            this.nextToken();
            if(!(_loc2_ && _loc2_))
            {
               §§push(this.token);
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  §§push(§§pop().type);
                  if(_loc3_ || _loc3_)
                  {
                     §§push(JSONTokenType.RIGHT_BRACKET);
                     if(!(_loc2_ && Boolean(_loc1_)))
                     {
                        if(§§pop() == §§pop())
                        {
                           if(!_loc2_)
                           {
                              return _loc1_;
                           }
                           addr154:
                           §§push(this.tokenizer);
                           §§push("Leading commas are not supported.  Expecting \']\' but found ");
                           if(_loc3_)
                           {
                              §§push(§§pop() + this.token.value);
                           }
                           §§pop().parseError(§§pop());
                        }
                        else
                        {
                           §§push(this.strict);
                           if(!_loc2_)
                           {
                              §§push(!§§pop());
                              if(_loc3_ || Boolean(this))
                              {
                              }
                              addr118:
                              if(§§pop())
                              {
                                 if(_loc3_ || Boolean(_loc1_))
                                 {
                                    §§goto(addr126);
                                 }
                              }
                           }
                           if(§§pop())
                           {
                              if(!(_loc2_ && Boolean(this)))
                              {
                                 §§pop();
                                 if(_loc3_)
                                 {
                                    §§push(this.token);
                                    if(!(_loc2_ && Boolean(this)))
                                    {
                                       §§push(§§pop().type);
                                       if(_loc2_ && _loc3_)
                                       {
                                       }
                                       addr133:
                                       §§push(JSONTokenType.RIGHT_BRACKET);
                                    }
                                 }
                                 §§goto(addr126);
                              }
                           }
                           §§goto(addr118);
                        }
                     }
                     addr135:
                     if(§§pop() == §§pop())
                     {
                        if(_loc3_ || Boolean(this))
                        {
                           addr126:
                           this.nextToken();
                           if(_loc3_)
                           {
                              §§push(this.token);
                           }
                           return _loc1_;
                        }
                     }
                     else
                     {
                        §§goto(addr154);
                     }
                  }
                  §§push(JSONTokenType.COMMA);
                  if(!(_loc2_ && _loc2_))
                  {
                     §§goto(addr118);
                     §§push(§§pop() == §§pop());
                  }
                  §§goto(addr135);
               }
               §§goto(addr133);
               §§push(§§pop().type);
            }
         }
         while(true)
         {
            _loc1_.push(this.parseValue());
            if(!(_loc2_ && _loc3_))
            {
               this.nextToken();
               if(_loc3_ || Boolean(_loc1_))
               {
                  §§push(this.token);
                  if(!_loc2_)
                  {
                     §§push(§§pop().type);
                     if(!_loc2_)
                     {
                        §§push(JSONTokenType.RIGHT_BRACKET);
                        if(!(_loc2_ && Boolean(_loc1_)))
                        {
                           if(§§pop() == §§pop())
                           {
                              if(!(_loc2_ && Boolean(this)))
                              {
                                 return _loc1_;
                              }
                           }
                        }
                        addr240:
                        if(§§pop() == §§pop())
                        {
                           if(_loc2_ && _loc3_)
                           {
                           }
                           addr272:
                           if(this.token.type == JSONTokenType.RIGHT_BRACKET)
                           {
                              if(_loc3_ || _loc3_)
                              {
                                 break;
                              }
                           }
                           else
                           {
                              addr296:
                           }
                        }
                        else
                        {
                           §§push(this.tokenizer);
                           §§push("Expecting ] or , but found ");
                           if(_loc3_)
                           {
                              §§push(§§pop() + this.token.value);
                           }
                           §§pop().parseError(§§pop());
                        }
                        continue;
                     }
                     addr231:
                     §§push(JSONTokenType.COMMA);
                     if(_loc3_ || _loc2_)
                     {
                        §§goto(addr240);
                     }
                     §§goto(addr272);
                  }
                  addr223:
                  §§push(§§pop().type);
                  if(_loc3_ || _loc3_)
                  {
                     §§goto(addr231);
                  }
                  §§goto(addr272);
               }
               this.nextToken();
               if(_loc3_ || _loc3_)
               {
                  if(!this.strict)
                  {
                     if(_loc3_ || _loc2_)
                     {
                        §§goto(addr272);
                     }
                  }
                  §§goto(addr296);
               }
               break;
            }
            §§push(this.token);
            if(!(_loc2_ && Boolean(this)))
            {
               §§goto(addr223);
            }
            §§goto(addr272);
         }
         return _loc1_;
      }
      
      public function getValue() : *
      {
         return this.value;
      }
      
      private function parseValue() : Object
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            if(this.token == null)
            {
               if(_loc3_ || _loc1_)
               {
               }
            }
            §§push(this.token);
            loop0:
            while(true)
            {
               §§push(§§pop().type);
               if(_loc3_ || _loc3_)
               {
                  var _loc1_:* = §§pop();
                  if(!(_loc2_ && _loc2_))
                  {
                     §§push(JSONTokenType.LEFT_BRACE);
                     if(_loc3_ || Boolean(this))
                     {
                        §§push(_loc1_);
                        if(!(_loc2_ && Boolean(this)))
                        {
                           if(§§pop() === §§pop())
                           {
                              if(!(_loc2_ && _loc1_))
                              {
                                 addr358:
                                 §§push(0);
                                 if(_loc2_ && _loc2_)
                                 {
                                    addr226:
                                    §§push(_loc1_);
                                    if(_loc2_)
                                    {
                                    }
                                    addr349:
                                    if(§§pop() !== §§pop())
                                    {
                                       §§push(8);
                                    }
                                 }
                              }
                              else
                              {
                                 addr208:
                                 §§push(1);
                                 if(_loc3_ || Boolean(this))
                                 {
                                 }
                                 §§goto(addr358);
                              }
                              addr269:
                              §§push(_loc1_);
                              if(_loc3_ || Boolean(this))
                              {
                                 if(§§pop() === §§pop())
                                 {
                                    if(!(_loc2_ && _loc1_))
                                    {
                                       §§push(4);
                                       if(_loc2_)
                                       {
                                          addr327:
                                          §§push(_loc1_);
                                          if(_loc3_)
                                          {
                                             addr330:
                                             if(§§pop() === §§pop())
                                             {
                                                if(_loc3_)
                                                {
                                                   addr340:
                                                   §§push(6);
                                                   if(_loc2_)
                                                   {
                                                   }
                                                }
                                             }
                                             else
                                             {
                                                §§push(JSONTokenType.NAN);
                                                if(_loc2_)
                                                {
                                                }
                                             }
                                          }
                                       }
                                       else
                                       {
                                          addr288:
                                       }
                                    }
                                    else
                                    {
                                       addr314:
                                       §§push(5);
                                       if(_loc2_ && Boolean(this))
                                       {
                                       }
                                    }
                                    §§goto(addr358);
                                    §§goto(addr358);
                                 }
                                 else
                                 {
                                    §§push(JSONTokenType.FALSE);
                                    if(_loc3_ || _loc1_)
                                    {
                                    }
                                 }
                                 §§push(_loc1_);
                              }
                              §§goto(addr349);
                           }
                           else
                           {
                              §§push(JSONTokenType.LEFT_BRACKET);
                              if(!_loc2_)
                              {
                                 §§push(_loc1_);
                                 if(_loc3_)
                                 {
                                    if(§§pop() === §§pop())
                                    {
                                       if(!(_loc2_ && _loc3_))
                                       {
                                          §§goto(addr208);
                                       }
                                       else
                                       {
                                          addr232:
                                          §§push(2);
                                          if(_loc2_ && _loc3_)
                                          {
                                          }
                                          §§goto(addr358);
                                       }
                                    }
                                    else
                                    {
                                       §§push(JSONTokenType.STRING);
                                       if(_loc3_ || _loc2_)
                                       {
                                          §§goto(addr226);
                                       }
                                    }
                                    §§goto(addr269);
                                 }
                                 §§goto(addr226);
                              }
                           }
                           addr353:
                           §§goto(addr358);
                        }
                        if(§§pop() === §§pop())
                        {
                           if(!_loc2_)
                           {
                              §§goto(addr232);
                           }
                           else
                           {
                              addr256:
                              §§push(3);
                              if(!_loc3_)
                              {
                                 §§goto(addr288);
                              }
                           }
                           §§goto(addr358);
                        }
                        else
                        {
                           §§push(JSONTokenType.NUMBER);
                           if(!(_loc2_ && Boolean(this)))
                           {
                              §§push(_loc1_);
                              if(!_loc2_)
                              {
                                 if(§§pop() === §§pop())
                                 {
                                    if(!_loc2_)
                                    {
                                       §§goto(addr256);
                                    }
                                    else
                                    {
                                       §§goto(addr314);
                                    }
                                 }
                                 else
                                 {
                                    §§push(JSONTokenType.TRUE);
                                    if(!(_loc2_ && _loc2_))
                                    {
                                       §§goto(addr269);
                                    }
                                 }
                                 §§goto(addr358);
                              }
                              addr306:
                              if(§§pop() === §§pop())
                              {
                                 if(!(_loc2_ && _loc1_))
                                 {
                                    §§goto(addr314);
                                 }
                                 else
                                 {
                                    §§goto(addr340);
                                 }
                              }
                              else
                              {
                                 §§push(JSONTokenType.NULL);
                                 if(_loc3_)
                                 {
                                 }
                              }
                              §§goto(addr343);
                           }
                        }
                        §§goto(addr327);
                     }
                     §§push(_loc1_);
                     if(_loc3_ || Boolean(this))
                     {
                        §§goto(addr306);
                     }
                     §§goto(addr330);
                  }
                  §§push(7);
                  if(!_loc2_)
                  {
                     §§goto(addr353);
                  }
                  §§goto(addr358);
               }
               switch(§§pop())
               {
                  case 0:
                     return this.parseObject();
                  case 1:
                     return this.parseArray();
                  case 2:
                  case 3:
                  case 4:
                  case 5:
                  case 6:
                     §§push(this.token);
                     if(!(_loc2_ && _loc2_))
                     {
                        break loop0;
                     }
                     continue;
                  case 7:
                     if(!this.strict)
                     {
                        if(!_loc3_)
                        {
                           break;
                        }
                        §§push(this.token);
                        if(!(_loc2_ && Boolean(this)))
                        {
                           return §§pop().value;
                        }
                        continue;
                     }
                     addr118:
                     §§push(this.tokenizer);
                     if(!(_loc2_ && _loc3_))
                     {
                        §§push("Unexpected ");
                        if(_loc3_)
                        {
                           §§push(this.token);
                           if(_loc3_)
                           {
                              §§push(§§pop() + §§pop().value);
                              if(!(_loc2_ && _loc3_))
                              {
                                 §§pop().parseError(§§pop());
                                 if(_loc3_)
                                 {
                                    break;
                                 }
                                 addr360:
                                 return null;
                                 addr133:
                              }
                           }
                           addr130:
                           §§pop().parseError(§§pop() + §§pop().value);
                           addr128:
                           if(_loc3_)
                           {
                              §§goto(addr133);
                           }
                           §§goto(addr360);
                        }
                        addr126:
                        §§goto(addr128);
                        §§push(this.token);
                     }
                     §§push("Unexpected ");
                     if(_loc3_ || Boolean(this))
                     {
                        §§goto(addr126);
                     }
                     §§goto(addr130);
               }
               §§goto(addr118);
            }
            return §§pop().value;
            addr31:
         }
         this.tokenizer.parseError("Unexpected end of input");
         §§goto(addr31);
      }
   }
}

