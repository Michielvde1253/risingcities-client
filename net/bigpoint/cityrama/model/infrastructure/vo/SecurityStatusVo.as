package net.bigpoint.cityrama.model.infrastructure.vo
{
   import flash.errors.IllegalOperationError;
   import net.bigpoint.cityrama.constants.ServerTagConstants;
   
   public class SecurityStatusVo
   {
      public static const LEVEL_0:int = 0;
      
      public static const LEVEL_1:int = 1;
      
      public static const LEVEL_2:int = 2;
      
      public static const BLOCKED_BY_DEVICE:int = 99;
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_ || _loc1_)
      {
         LEVEL_0 = 0;
         if(_loc2_)
         {
            LEVEL_1 = 1;
            if(!_loc1_)
            {
               LEVEL_2 = 2;
               if(_loc1_ && _loc2_)
               {
               }
            }
            addr65:
            BLOCKED_BY_DEVICE = 99;
            if(_loc2_ || _loc2_)
            {
            }
            §§goto(addr78);
         }
         §§goto(addr75);
      }
      
      public static const LEVEL_3:int = 3;
      
      if(!(_loc1_ && _loc2_))
      {
         §§goto(addr65);
      }
      addr75:
      
      private static const MAXLEVEL:int = LEVEL_3;
      
      addr78:
      
      private var _originID:Number = -1;
      
      private var _x:int;
      
      private var _y:int;
      
      private var _securtiyType:String;
      
      private var _level:int;
      
      public function SecurityStatusVo(param1:int, param2:int, param3:String, param4:Number = -1, param5:int = 0)
      {
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         if(_loc6_ || Boolean(param3))
         {
            super();
            if(_loc6_)
            {
            }
            §§goto(addr68);
         }
         this._x = param1;
         if(!(_loc7_ && Boolean(param3)))
         {
            this._y = param2;
            if(_loc6_ || Boolean(this))
            {
               this._originID = param4;
               if(_loc7_ && Boolean(param3))
               {
               }
            }
            §§goto(addr78);
         }
         addr68:
         this.securtiyType = param3;
         if(!(_loc7_ && Boolean(param3)))
         {
            addr78:
            this.level = param5;
         }
      }
      
      public function clone() : SecurityStatusVo
      {
         return new SecurityStatusVo(this.x,this.y,this.securtiyType,this.originID,this.level);
      }
      
      public function get securtiyType() : String
      {
         return this._securtiyType;
      }
      
      public function set securtiyType(param1:String) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:* = param1;
         if(!_loc4_)
         {
            §§push(ServerTagConstants.FIRE_DEPARTMENT);
            if(_loc3_)
            {
               §§push(_loc2_);
               if(!(_loc4_ && _loc3_))
               {
                  if(§§pop() === §§pop())
                  {
                     if(!(_loc4_ && Boolean(_loc2_)))
                     {
                        §§push(0);
                        if(_loc3_)
                        {
                        }
                     }
                     addr114:
                  }
                  else
                  {
                     §§push(ServerTagConstants.POLICE_DEPARTMENT);
                     if(!(_loc4_ && Boolean(_loc2_)))
                     {
                        §§push(_loc2_);
                        if(!_loc4_)
                        {
                           if(§§pop() === §§pop())
                           {
                              if(_loc3_ || Boolean(_loc2_))
                              {
                              }
                           }
                           else
                           {
                              §§push(ServerTagConstants.HOSPITAL);
                           }
                           addr111:
                           §§push(2);
                           if(_loc3_)
                           {
                              §§goto(addr114);
                           }
                        }
                     }
                  }
                  addr119:
                  switch(§§pop())
                  {
                     case 0:
                     case 1:
                     case 2:
                        this._securtiyType = param1;
                        if(_loc4_)
                        {
                        }
                        return;
                     default:
                        throw IllegalOperationError("unkown Type: " + param1);
                  }
               }
               addr110:
               if(§§pop() === §§pop())
               {
                  §§goto(addr111);
               }
               else
               {
                  §§push(3);
               }
               §§goto(addr119);
            }
            §§goto(addr110);
            §§push(_loc2_);
         }
         §§push(1);
         if(!(_loc3_ || Boolean(this)))
         {
            §§goto(addr114);
         }
         §§goto(addr119);
      }
      
      public function get level() : int
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            §§push(this._level);
            if(!_loc2_)
            {
               §§push(BLOCKED_BY_DEVICE);
               if(!_loc2_)
               {
                  §§push(§§pop() == §§pop());
                  if(_loc1_ || Boolean(this))
                  {
                     §§push(!§§pop());
                     if(_loc1_)
                     {
                        if(§§pop())
                        {
                           if(_loc1_)
                           {
                              §§pop();
                              if(_loc1_)
                              {
                                 addr74:
                                 §§push(this._level);
                                 if(_loc1_)
                                 {
                                    §§push(MAXLEVEL);
                                 }
                                 §§push(§§pop());
                                 if(_loc1_)
                                 {
                                    addr77:
                                 }
                                 §§goto(addr88);
                              }
                           }
                        }
                     }
                  }
                  §§goto(addr65);
               }
               addr65:
               if(!§§pop())
               {
                  §§push(this._level);
                  if(_loc2_ && Boolean(this))
                  {
                  }
               }
               addr88:
               return §§pop();
               §§push(§§pop() > §§pop());
            }
            §§goto(addr88);
            §§push(§§pop());
         }
         §§push(MAXLEVEL);
         if(!(_loc2_ && _loc2_))
         {
            §§goto(addr74);
         }
         §§goto(addr77);
      }
      
      public function set level(param1:int) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this._level = param1;
         }
      }
      
      public function get x() : int
      {
         return this._x;
      }
      
      public function get y() : int
      {
         return this._y;
      }
      
      public function get originID() : Number
      {
         return this._originID;
      }
      
      public function set x(param1:int) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(this)))
         {
            this._x = param1;
         }
      }
      
      public function set y(param1:int) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this._y = param1;
         }
      }
   }
}

