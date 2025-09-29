package com.greensock.plugins
{
   import com.greensock.*;
   import flash.display.*;
   
   public class FrameLabelPlugin extends FramePlugin
   {
      public static const API:Number = 1;
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!(_loc1_ && _loc2_))
      {
         API = 1;
      }
      
      public function FrameLabelPlugin()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            super();
            if(_loc2_ && _loc2_)
            {
            }
            §§goto(addr39);
         }
         this.propName = "frameLabel";
         addr39:
      }
      
      override public function onInitTween(param1:Object, param2:*, param3:TweenLite) : Boolean
      {
         var _loc8_:Boolean = false;
         var _loc9_:Boolean = true;
         if(!(_loc8_ && param2))
         {
            §§push(!param3.target);
            if(!(_loc8_ && Boolean(this)))
            {
               §§push(§§pop() is MovieClip);
               if(_loc9_ || Boolean(param3))
               {
                  if(§§pop())
                  {
                     if(_loc9_)
                     {
                        §§push(false);
                     }
                  }
                  else
                  {
                     _target = param1 as MovieClip;
                     if(_loc8_)
                     {
                     }
                  }
                  var _loc4_:Array = _target.currentLabels;
                  var _loc5_:String = param2;
                  var _loc6_:* = _target.currentFrame;
                  var _loc7_:* = int(_loc4_.length);
                  addr63:
                  while(true)
                  {
                     §§push(_loc7_);
                     if(!_loc8_)
                     {
                        while(true)
                        {
                           §§push(§§pop());
                           if(!_loc8_)
                           {
                              §§push(§§pop() - 1);
                           }
                           _loc7_ = §§pop();
                        }
                        addr109:
                     }
                     while(true)
                     {
                        if(!§§pop())
                        {
                           if(_loc9_ || Boolean(this))
                           {
                              break;
                           }
                           addTween(this,"frame",this.frame,_loc6_,"frame");
                           return true;
                        }
                        §§goto(addr148);
                     }
                     if(this.frame != _loc6_)
                     {
                        if(_loc9_ || Boolean(this))
                        {
                           §§goto(addr140);
                        }
                     }
                     addr148:
                     if(_loc4_[_loc7_].name == _loc5_)
                     {
                        if(_loc9_)
                        {
                           §§push(int(_loc4_[_loc7_].frame));
                           if(_loc9_)
                           {
                              _loc6_ = §§pop();
                              if(_loc9_)
                              {
                              }
                           }
                           else
                           {
                              §§goto(addr109);
                           }
                        }
                        break loop2;
                     }
                     continue;
                  }
               }
            }
            return §§pop();
         }
         this.frame = _target.currentFrame;
         §§goto(addr63);
      }
   }
}

