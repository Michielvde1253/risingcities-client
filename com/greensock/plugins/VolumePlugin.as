package com.greensock.plugins
{
   import com.greensock.*;
   import flash.media.SoundTransform;
   
   public class VolumePlugin extends TweenPlugin
   {
      public static const API:Number = 1;
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_ || _loc1_)
      {
         API = 1;
      }
      
      protected var _target:Object;
      
      protected var _st:SoundTransform;
      
      public function VolumePlugin()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc1_)
         {
            super();
            if(_loc2_)
            {
               this.propName = "volume";
               if(_loc2_)
               {
               }
               §§goto(addr41);
            }
         }
         this.overwriteProps = ["volume"];
         addr41:
      }
      
      override public function onInitTween(param1:Object, param2:*, param3:TweenLite) : Boolean
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         if(!(_loc5_ && Boolean(this)))
         {
            §§push(isNaN(param2));
            if(_loc4_ || param2)
            {
               §§push(§§pop());
               if(!(_loc5_ && Boolean(this)))
               {
                  if(!§§pop())
                  {
                     if(_loc4_ || Boolean(param3))
                     {
                        §§pop();
                        if(_loc4_ || Boolean(param3))
                        {
                           §§push(Boolean(param1.hasOwnProperty("volume")));
                           if(_loc5_)
                           {
                           }
                           addr72:
                           §§pop();
                           if(_loc4_)
                           {
                           }
                           addr97:
                           _target = param1;
                           if(_loc4_)
                           {
                           }
                           §§goto(addr108);
                        }
                        _st = _target.soundTransform;
                        if(!_loc5_)
                        {
                           §§goto(addr108);
                        }
                        addr108:
                        addTween(_st,"volume",_st.volume,param2,"volume");
                        return true;
                     }
                     §§goto(addr94);
                  }
               }
               addr69:
               if(!§§pop())
               {
                  if(_loc5_)
                  {
                  }
                  §§goto(addr72);
               }
               if(§§pop())
               {
                  if(!_loc5_)
                  {
                     §§push(false);
                     if(!_loc5_)
                     {
                        addr94:
                        return §§pop();
                     }
                  }
                  §§goto(addr72);
               }
               §§goto(addr97);
            }
            §§goto(addr69);
            §§push(§§pop());
         }
         §§push(!param1.hasOwnProperty("soundTransform"));
         if(!_loc5_)
         {
            §§goto(addr69);
         }
         §§goto(addr72);
      }
      
      override public function set changeFactor(param1:Number) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            updateTweens(param1);
            if(!_loc3_)
            {
               _target.soundTransform = _st;
            }
         }
      }
   }
}

