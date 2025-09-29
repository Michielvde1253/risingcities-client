package net.bigpoint.as3toolbox.bitmapclip
{
   import flash.display.Stage;
   import flash.events.Event;
   import flash.utils.getTimer;
   
   internal class AnimationManager
   {
      private static var clipList:Vector.<BitmapClip>;
      
      private static var deltaTime:int = 0;
      
      private static var stage:Stage;
      
      private static var enterFrameHandlerAdded:Boolean;
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_ || _loc2_)
      {
         deltaTime = 0;
         if(_loc2_ || AnimationManager)
         {
         }
         §§goto(addr41);
      }
      
      private static var oldDeltaTime:int = -1;
      
      addr41:
      
      public function AnimationManager()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super();
         }
      }
      
      public static function initStage(param1:Stage) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            if(stage == null)
            {
               if(!(_loc3_ && AnimationManager))
               {
                  stage = param1;
               }
            }
         }
      }
      
      private static function handleEnterFrame(param1:Event) : void
      {
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = true;
         var _loc5_:BitmapClip = null;
         var _loc2_:int = int(clipList.length - 1);
         if(_loc7_ || AnimationManager)
         {
            if(_loc2_ == -1)
            {
               if(_loc6_)
               {
               }
            }
            §§goto(addr52);
         }
         stage.removeEventListener(Event.ENTER_FRAME,handleEnterFrame);
         if(_loc7_)
         {
            enterFrameHandlerAdded = false;
            if(!(_loc6_ && Boolean(param1)))
            {
               return;
            }
         }
         addr52:
         var _loc3_:uint = uint(getTimer());
         if(!_loc6_)
         {
            deltaTime = _loc3_ - oldDeltaTime;
            if(_loc7_)
            {
            }
            §§goto(addr68);
         }
         oldDeltaTime = _loc3_;
         addr68:
         §§push(_loc2_);
         if(!_loc6_)
         {
            §§push(§§pop());
         }
         var _loc4_:* = §§pop();
         while(_loc4_ > -1)
         {
            _loc5_ = clipList[_loc4_];
            §§push(_loc5_.remove);
            if(!_loc6_)
            {
               §§push(§§pop());
               if(_loc7_ || Boolean(param1))
               {
                  §§push(§§pop());
                  if(!(_loc6_ && AnimationManager))
                  {
                     if(!§§pop())
                     {
                        if(!(_loc6_ && AnimationManager))
                        {
                           §§pop();
                           if(!_loc6_)
                           {
                              §§push(_loc5_.parent == null);
                              if(_loc6_)
                              {
                              }
                           }
                           addr127:
                           clipList.splice(_loc4_,1);
                           if(_loc7_)
                           {
                              addr148:
                              §§push(_loc5_.parent == null);
                              if(_loc7_)
                              {
                                 §§push(§§pop());
                              }
                              §§pop();
                              if(!_loc7_)
                              {
                                 continue;
                              }
                              §§push(_loc5_._autoDeleteCache);
                              if(_loc7_ || Boolean(_loc3_))
                              {
                              }
                           }
                           addr176:
                           _loc5_.unregisterCacheID();
                           if(_loc7_)
                           {
                              addr180:
                           }
                           §§push(_loc4_);
                           if(!_loc6_)
                           {
                              §§push(§§pop() - 1);
                           }
                           _loc4_ = §§pop();
                           continue;
                        }
                        addr160:
                        §§push(§§pop());
                     }
                     if(§§pop())
                     {
                        if(_loc7_)
                        {
                           §§goto(addr127);
                        }
                     }
                     else
                     {
                        _loc5_.update(deltaTime);
                        if(!(_loc7_ || AnimationManager))
                        {
                           continue;
                        }
                     }
                     §§goto(addr127);
                  }
                  if(§§pop())
                  {
                     if(!(_loc6_ && Boolean(_loc2_)))
                     {
                        §§goto(addr148);
                     }
                     §§goto(addr160);
                  }
               }
            }
            if(§§pop())
            {
               if(_loc7_ || Boolean(_loc2_))
               {
                  §§goto(addr176);
               }
               §§goto(addr127);
            }
            §§goto(addr180);
         }
      }
      
      internal static function addClip(param1:BitmapClip) : void
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         var _loc2_:BitmapClip = null;
         if(_loc5_)
         {
            if(clipList == null)
            {
               if(_loc5_ || Boolean(_loc2_))
               {
                  clipList = new Vector.<BitmapClip>();
               }
            }
         }
         var _loc3_:int = 0;
         var _loc4_:* = clipList;
         while(true)
         {
            for each(_loc2_ in _loc4_)
            {
               if(!(_loc5_ || Boolean(_loc3_)))
               {
                  break;
               }
               if(_loc2_ == param1)
               {
                  if(_loc5_)
                  {
                     break;
                  }
               }
            }
            if(_loc5_)
            {
               clipList.push(param1);
            }
            return;
         }
      }
      
      internal static function addEnterFrameHandler() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && AnimationManager))
         {
            if(!enterFrameHandlerAdded)
            {
               if(!(_loc2_ && _loc2_))
               {
                  oldDeltaTime = getTimer();
                  if(!_loc2_)
                  {
                     stage.addEventListener(Event.ENTER_FRAME,handleEnterFrame);
                     if(_loc1_ || AnimationManager)
                     {
                     }
                  }
               }
               enterFrameHandlerAdded = true;
            }
         }
      }
   }
}

