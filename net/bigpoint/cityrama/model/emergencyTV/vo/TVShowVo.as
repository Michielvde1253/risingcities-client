package net.bigpoint.cityrama.model.emergencyTV.vo
{
   public class TVShowVo
   {
      public static const START:String = "START";
      
      public static const SUCCESS:String = "SUCCESS";
      
      public static const FAIL:String = "FAIL";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_ || _loc2_)
      {
         START = "START";
         if(!_loc2_)
         {
            SUCCESS = "SUCCESS";
            if(!(_loc2_ && _loc1_))
            {
               FAIL = "FAIL";
               if(_loc2_ && _loc2_)
               {
               }
            }
            §§goto(addr62);
         }
      }
      
      public static const NONE:String = "NONE";
      
      addr62:
      
      private var _emergencyGfxId:Number;
      
      private var _reporterFrameRate:int = 12;
      
      private var _professionalFrameRate:int = 12;
      
      private var _backGroundFrameRate:int = 12;
      
      private var _state:String;
      
      private var _mainDept:String;
      
      public function TVShowVo(param1:Number = 0, param2:String = "", param3:String = "NONE")
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         if(!(_loc5_ && Boolean(param1)))
         {
            super();
            if(_loc4_)
            {
               this._emergencyGfxId = param1;
               if(!(_loc5_ && Boolean(param1)))
               {
                  this._mainDept = param2;
                  if(_loc4_ || Boolean(param3))
                  {
                     this._state = param3;
                  }
               }
            }
         }
      }
      
      public function get reporterMC() : String
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         §§push(this._state);
         loop0:
         while(true)
         {
            var _loc1_:* = §§pop();
            if(_loc2_ || _loc2_)
            {
               §§push(START);
               if(!_loc3_)
               {
                  §§push(_loc1_);
                  if(!(_loc3_ && _loc1_))
                  {
                     if(§§pop() === §§pop())
                     {
                        if(_loc3_)
                        {
                           addr145:
                           §§push(1);
                           if(_loc3_ && _loc1_)
                           {
                           }
                        }
                     }
                     else
                     {
                        §§push(SUCCESS);
                        if(_loc2_ || Boolean(this))
                        {
                        }
                        addr162:
                        §§push(_loc1_);
                     }
                     addr177:
                     switch(§§pop())
                     {
                        case 0:
                           §§push(this._mainDept);
                           if(_loc2_ || Boolean(this))
                           {
                              §§push("_tv_reporter_start");
                              if(!(_loc3_ && _loc1_))
                              {
                                 §§push(§§pop() + §§pop());
                                 if(_loc2_)
                                 {
                                    return §§pop();
                                 }
                              }
                              §§goto(addr59);
                           }
                           addr48:
                           §§push("_animation_success");
                           if(_loc3_ && _loc1_)
                           {
                              break;
                           }
                           §§push(§§pop() + §§pop());
                           if(!_loc2_)
                           {
                              break loop0;
                           }
                           addr59:
                           return §§pop();
                           break;
                        case 1:
                           §§push(this._mainDept);
                           if(_loc3_ && _loc1_)
                           {
                              addr67:
                              §§push("_animation_fail");
                              break;
                           }
                           §§goto(addr48);
                           break;
                        case 2:
                           §§push(this._mainDept);
                           if(_loc2_)
                           {
                              §§goto(addr67);
                              break;
                           }
                           continue;
                        default:
                           §§push("");
                     }
                     §§push(§§pop() + §§pop());
                     if(_loc2_)
                     {
                        return §§pop();
                     }
                     break;
                  }
                  addr163:
                  if(§§pop() === §§pop())
                  {
                     addr164:
                     §§push(2);
                     if(_loc2_ || _loc2_)
                     {
                     }
                  }
                  else
                  {
                     §§push(3);
                  }
                  §§goto(addr177);
               }
               §§push(_loc1_);
               if(!(_loc3_ && _loc2_))
               {
                  if(§§pop() === §§pop())
                  {
                     if(_loc2_ || _loc3_)
                     {
                        §§goto(addr145);
                     }
                     §§goto(addr177);
                  }
                  else
                  {
                     §§goto(addr162);
                     §§push(FAIL);
                  }
                  §§goto(addr164);
               }
               §§goto(addr163);
            }
            §§push(0);
            if(_loc2_ || _loc2_)
            {
            }
            §§goto(addr177);
         }
         return §§pop();
      }
      
      public function get backGroundMC() : String
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         §§push(this._state);
         loop0:
         while(true)
         {
            var _loc1_:* = §§pop();
            if(_loc3_ || Boolean(this))
            {
               §§push(START);
               if(!_loc2_)
               {
                  §§push(_loc1_);
                  if(!_loc2_)
                  {
                     if(§§pop() === §§pop())
                     {
                        if(!_loc2_)
                        {
                           §§push(0);
                           if(_loc3_ || _loc1_)
                           {
                           }
                        }
                        addr163:
                        switch(§§pop())
                        {
                           case 0:
                              §§push(this._emergencyGfxId);
                              if(!(_loc2_ && _loc3_))
                              {
                                 §§push("_tv_bg_start");
                                 if(!_loc2_)
                                 {
                                    §§push(§§pop() + §§pop());
                                    if(!(_loc2_ && _loc2_))
                                    {
                                       return §§pop();
                                    }
                                    break loop0;
                                 }
                                 addr168:
                                 §§push(§§pop() + §§pop());
                                 break loop0;
                              }
                              break;
                           case 1:
                              §§push(this._mainDept);
                              if(_loc3_ || _loc2_)
                              {
                                 §§push("_tv_bg_success");
                                 if(!(_loc2_ && _loc3_))
                                 {
                                    §§push(§§pop() + §§pop());
                                    if(_loc3_)
                                    {
                                       return §§pop();
                                    }
                                    break loop0;
                                 }
                              }
                              else
                              {
                                 addr73:
                                 §§push("_tv_bg_fail");
                              }
                              §§push(§§pop() + §§pop());
                              if(!(_loc2_ && _loc1_))
                              {
                                 return §§pop();
                              }
                              break loop0;
                           case 2:
                              §§push(this._mainDept);
                              if(!(_loc2_ && _loc1_))
                              {
                                 §§goto(addr73);
                                 break;
                              }
                              continue;
                           default:
                              §§push(this._emergencyGfxId);
                        }
                        §§goto(addr168);
                        §§push("_tv_bg_start");
                     }
                     else
                     {
                        §§push(SUCCESS);
                        if(_loc3_)
                        {
                           §§push(_loc1_);
                           if(_loc3_ || _loc1_)
                           {
                              if(§§pop() === §§pop())
                              {
                                 if(_loc3_)
                                 {
                                 }
                                 §§goto(addr163);
                              }
                              else
                              {
                                 §§push(FAIL);
                              }
                           }
                        }
                     }
                     addr150:
                     §§push(2);
                     if(_loc3_ || _loc3_)
                     {
                        addr158:
                     }
                     §§goto(addr163);
                  }
                  addr149:
                  if(§§pop() === §§pop())
                  {
                     §§goto(addr150);
                  }
                  else
                  {
                     §§push(3);
                  }
                  §§goto(addr163);
               }
               §§goto(addr149);
               §§push(_loc1_);
            }
            §§push(1);
            if(_loc2_)
            {
               §§goto(addr158);
            }
            §§goto(addr163);
         }
         return §§pop();
      }
      
      public function get backGroundlibName() : String
      {
         return this.backGroundMC;
      }
      
      public function get reporterLib() : String
      {
         return this.reporterMC;
      }
      
      public function get swfName() : String
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         §§push(this._state);
         do
         {
            var _loc1_:* = §§pop();
            if(_loc3_ || _loc3_)
            {
               §§push(SUCCESS);
               if(_loc3_ || _loc3_)
               {
                  §§push(_loc1_);
                  if(_loc3_)
                  {
                     if(§§pop() === §§pop())
                     {
                        if(_loc2_ && _loc3_)
                        {
                        }
                        addr95:
                        switch(§§pop())
                        {
                           case 0:
                           case 1:
                              break;
                           default:
                              return this._emergencyGfxId.toString();
                        }
                     }
                     else
                     {
                        §§push(FAIL);
                     }
                     addr87:
                     §§push(1);
                     if(_loc3_)
                     {
                     }
                     §§goto(addr95);
                  }
                  addr86:
                  if(§§pop() === §§pop())
                  {
                     §§goto(addr87);
                  }
                  else
                  {
                     §§push(2);
                  }
                  §§goto(addr95);
               }
               §§goto(addr86);
               §§push(_loc1_);
            }
            §§push(0);
            if(_loc2_ && _loc1_)
            {
            }
            §§goto(addr95);
            §§push(this._mainDept);
         }
         while(_loc2_ && _loc1_);
         
         return §§pop() + "_tv";
      }
      
      public function get reporterSwfName() : String
      {
         return this._mainDept + "_tv";
      }
      
      public function get reporterFrameRate() : int
      {
         return this._reporterFrameRate;
      }
      
      public function get backGroundFrameRate() : int
      {
         return this._backGroundFrameRate;
      }
      
      public function get state() : String
      {
         return this._state;
      }
      
      public function set reporterFrameRate(param1:int) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this._reporterFrameRate = param1;
         }
      }
      
      public function set backGroundFrameRate(param1:int) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            this._backGroundFrameRate = param1;
         }
      }
      
      public function get mainDept() : String
      {
         return this._mainDept;
      }
   }
}

