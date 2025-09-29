package com.greensock.plugins
{
   import com.greensock.*;
   
   public class ShortRotationPlugin extends TweenPlugin
   {
      public static const API:Number = 1;
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_ || _loc2_)
      {
         API = 1;
      }
      
      public function ShortRotationPlugin()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super();
            if(_loc1_ || _loc1_)
            {
            }
            §§goto(addr41);
         }
         this.propName = "shortRotation";
         if(!(_loc2_ && _loc1_))
         {
            §§goto(addr41);
         }
         addr41:
         this.overwriteProps = [];
      }
      
      override public function onInitTween(param1:Object, param2:*, param3:TweenLite) : Boolean
      {
         var _loc8_:Boolean = false;
         var _loc9_:Boolean = true;
         var _loc5_:* = null;
         if(!_loc8_)
         {
            if(typeof param2 == "number")
            {
               if(!_loc8_)
               {
                  §§push(false);
                  if(!(_loc8_ && Boolean(this)))
                  {
                     return §§pop();
                  }
               }
               §§goto(addr41);
            }
         }
         addr41:
         var _loc4_:* = §§pop();
         var _loc6_:* = 0;
         var _loc7_:* = param2;
         for(_loc6_ in _loc7_)
         {
            §§push(_loc6_);
            if(!_loc8_)
            {
               _loc5_ = §§pop();
               §§push(_loc5_);
            }
            if(§§pop() != "useRadians")
            {
               if(_loc9_)
               {
                  initRotation(param1,_loc5_,param1[_loc5_],typeof param2[_loc5_] == "number" ? Number(param2[_loc5_]) : param1[_loc5_] + Number(param2[_loc5_]),_loc4_);
               }
            }
         }
         Boolean(param2.useRadians == true);
         return true;
      }
      
      public function initRotation(param1:Object, param2:String, param3:Number, param4:Number, param5:Boolean = false) : void
      {
         var _loc8_:Boolean = true;
         var _loc9_:Boolean = false;
         if(!_loc9_)
         {
            addr37:
            if(!param5)
            {
               §§push(360);
               if(!_loc9_)
               {
                  addr36:
                  §§push(§§pop());
               }
            }
            var _loc6_:* = §§pop();
            §§push(param4);
            if(!_loc9_)
            {
               addr70:
               §§push(param3);
               if(_loc8_)
               {
                  §§push(§§pop() - §§pop());
                  if(_loc9_ && Boolean(param2))
                  {
                  }
                  addr69:
                  §§push(§§pop());
               }
               var _loc7_:* = §§pop();
               §§push(_loc7_);
               if(_loc8_)
               {
                  §§push(_loc6_);
                  if(!_loc9_)
                  {
                     §§push(§§pop() / 2);
                  }
                  §§push(§§pop() % §§pop());
                  if(!_loc9_)
                  {
                     if(§§pop() != §§pop())
                     {
                        if(_loc8_)
                        {
                           §§push(_loc7_);
                           if(!(_loc9_ && Boolean(param3)))
                           {
                              addr129:
                              if(§§pop() < 0)
                              {
                                 if(_loc8_)
                                 {
                                 }
                                 §§goto(addr166);
                              }
                              else
                              {
                                 §§push(_loc7_);
                                 if(!_loc9_)
                                 {
                                    §§push(_loc6_);
                                 }
                              }
                              §§push(§§pop());
                              if(_loc8_)
                              {
                              }
                              §§goto(addr133);
                           }
                           addr132:
                           addr133:
                           _loc7_ = §§pop();
                           if(_loc9_)
                           {
                           }
                           this.overwriteProps[this.overwriteProps.length] = param2;
                           addr166:
                           return;
                           §§push(§§pop());
                        }
                        §§push(_loc7_);
                        if(!(_loc9_ && Boolean(param1)))
                        {
                           §§push(_loc6_);
                           if(_loc8_)
                           {
                           }
                        }
                        §§goto(addr133);
                     }
                     addTween(param1,param2,param3,param3 + _loc7_,param2);
                     if(_loc8_ || Boolean(this))
                     {
                        §§goto(addr133);
                     }
                     §§goto(addr166);
                  }
                  §§push(§§pop() - §§pop());
                  if(_loc9_)
                  {
                  }
                  §§goto(addr129);
               }
               §§push(§§pop() + §§pop());
               if(_loc8_)
               {
                  §§push(§§pop());
                  if(_loc9_)
                  {
                  }
                  §§goto(addr132);
               }
               else
               {
                  §§goto(addr129);
               }
            }
            §§push(_loc6_);
            if(!(_loc9_ && Boolean(param2)))
            {
               §§push(§§pop() % §§pop());
               if(!(_loc9_ && Boolean(param2)))
               {
                  §§push(§§pop());
               }
               §§goto(addr69);
            }
            §§goto(addr70);
         }
         §§push(Math.PI * 2);
         if(!(_loc9_ && Boolean(param2)))
         {
            §§push(§§pop());
            if(_loc8_)
            {
            }
            §§goto(addr36);
         }
         §§goto(addr37);
      }
   }
}

