package com.greensock.motionPaths
{
   public class PathFollower
   {
      public var path:MotionPath;
      
      public var cachedProgress:Number;
      
      public var target:Object;
      
      public var cachedRawProgress:Number;
      
      public var cachedNext:PathFollower;
      
      public var autoRotate:Boolean;
      
      public var rotationOffset:Number;
      
      public var cachedPrev:PathFollower;
      
      public function PathFollower(param1:Object, param2:Boolean = false, param3:Number = 0)
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         if(_loc6_)
         {
            super();
            if(!_loc5_)
            {
               this.target = param1;
               if(_loc5_)
               {
               }
               addr37:
               this.rotationOffset = param3;
               if(_loc6_)
               {
               }
               §§goto(addr51);
            }
            §§goto(addr42);
         }
         this.autoRotate = param2;
         if(!_loc5_)
         {
            §§goto(addr37);
         }
         addr42:
         this.cachedProgress = this.cachedRawProgress = 0;
         addr51:
      }
      
      public function set progress(param1:Number) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(this))
         {
            §§push(param1);
            if(!(_loc2_ && _loc2_))
            {
               §§push(1);
               if(!_loc2_)
               {
                  if(§§pop() > §§pop())
                  {
                     if(!_loc2_)
                     {
                        this.cachedRawProgress = param1;
                        if(!_loc2_)
                        {
                           §§push(this);
                           §§push(param1);
                           if(_loc3_ || Boolean(param1))
                           {
                              §§push(§§pop() - int(param1));
                           }
                           §§pop().cachedProgress = §§pop();
                           if(_loc3_)
                           {
                              §§push(this.cachedProgress);
                              if(!_loc2_)
                              {
                                 §§push(0);
                                 if(_loc3_ || Boolean(this))
                                 {
                                    if(§§pop() == §§pop())
                                    {
                                       if(!_loc2_)
                                       {
                                          this.cachedProgress = 1;
                                          if(_loc3_)
                                          {
                                          }
                                       }
                                       else
                                       {
                                          addr99:
                                          §§push(this);
                                          §§push(param1);
                                          if(!(_loc2_ && Boolean(param1)))
                                          {
                                             §§push(§§pop() - (int(param1) - 1));
                                          }
                                          §§pop().cachedProgress = §§pop();
                                          if(_loc2_)
                                          {
                                             addr127:
                                             this.cachedProgress = param1;
                                             if(_loc2_ && _loc3_)
                                             {
                                             }
                                          }
                                       }
                                    }
                                 }
                              }
                           }
                           addr144:
                           §§push(this.path);
                           if(!(_loc2_ && _loc2_))
                           {
                              if(§§pop())
                              {
                                 if(!_loc2_)
                                 {
                                    addr156:
                                    §§push(this.path);
                                 }
                              }
                           }
                           §§pop().renderObjectAt(this.target,this.cachedProgress,this.autoRotate,this.rotationOffset);
                        }
                     }
                     §§goto(addr144);
                  }
                  else
                  {
                     §§push(param1);
                  }
               }
               addr86:
               if(§§pop() < §§pop())
               {
                  if(_loc3_)
                  {
                     this.cachedRawProgress = param1;
                     if(_loc3_ || _loc3_)
                     {
                        §§goto(addr99);
                     }
                  }
                  §§goto(addr156);
               }
               else
               {
                  this.cachedRawProgress = int(this.cachedRawProgress) + param1;
                  if(_loc3_)
                  {
                     §§goto(addr127);
                  }
               }
            }
            §§goto(addr86);
            §§push(0);
         }
      }
      
      public function set rawProgress(param1:Number) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            this.progress = param1;
         }
      }
      
      public function get rawProgress() : Number
      {
         return this.cachedRawProgress;
      }
      
      public function get progress() : Number
      {
         return this.cachedProgress;
      }
   }
}

