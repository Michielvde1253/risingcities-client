package net.bigpoint.as3toolbox.pathwalkmanager.manager
{
   import com.greensock.TimelineLite;
   import com.greensock.TweenMax;
   import com.greensock.easing.Linear;
   import flash.geom.Point;
   import flash.utils.Dictionary;
   import net.bigpoint.as3toolbox.pathwalkmanager.PathWalkManager;
   import net.bigpoint.as3toolbox.pathwalkmanager.events.PathEvent;
   import net.bigpoint.as3toolbox.pathwalkmanager.walker.interfaces.IWalker;
   import net.bigpoint.as3toolbox.pathwalkmanager.walker.interfaces.IWalkerSetter;
   import net.bigpoint.as3toolbox.pathwalkmanager.walker.objects.FriendlyWalker;
   import net.bigpoint.as3toolbox.pathwalkmanager.walker.objects.SimpleWalker;
   
   public class WalkManager
   {
      private var _tweenDictionary:Dictionary;
      
      private var _direction:Point;
      
      private var _substract:Point;
      
      private var _started:Boolean;
      
      public function WalkManager()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || Boolean(this))
         {
            super();
            if(_loc2_)
            {
               this._tweenDictionary = new Dictionary(true);
               if(_loc2_)
               {
               }
               §§goto(addr65);
            }
         }
         this._direction = new Point(0,0);
         if(!(_loc1_ && _loc1_))
         {
            this._substract = new Point(0,0);
         }
         addr65:
      }
      
      public function startWalk() : void
      {
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = true;
         var _loc1_:TimelineLite = null;
         var _loc3_:SimpleWalker = null;
         if(_loc7_ || _loc2_)
         {
            this._started = true;
         }
         var _loc2_:Number = PathWalkManager.instance.terrain.tileSize;
         for each(_loc3_ in PathWalkManager.instance.walkerContainer.walkers)
         {
            if(_loc7_ || Boolean(_loc3_))
            {
               this.runPath(_loc3_);
            }
         }
      }
      
      private function handlePathComplete(param1:IWalkerSetter) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:TimelineLite = this._tweenDictionary[param1];
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            param1.pathComplete();
            if(!(_loc4_ && Boolean(this)))
            {
               this.destructor(_loc2_,param1);
            }
         }
      }
      
      private function handleCellChanged(param1:SimpleWalker, param2:int, param3:int, param4:int, param5:int) : void
      {
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = true;
         if(!(_loc6_ && Boolean(param3)))
         {
            §§push(param1.currentCell);
            if(!(_loc6_ && Boolean(param1)))
            {
               addr49:
               §§push(param2);
               if(!(_loc6_ && Boolean(this)))
               {
                  §§pop().x = §§pop();
                  if(!(_loc6_ && Boolean(param1)))
                  {
                     §§push(param1.currentCell);
                  }
               }
               §§pop().y = §§pop();
               if(!(_loc6_ && Boolean(param2)))
               {
                  §§push(param1.nextCell);
                  if(_loc7_ || Boolean(this))
                  {
                     §§push(param4);
                     if(_loc7_ || Boolean(this))
                     {
                        §§pop().x = §§pop();
                        addr83:
                        if(!_loc6_)
                        {
                           §§push(param1.nextCell);
                        }
                        this._direction.x = param4;
                        if(_loc7_ || Boolean(param1))
                        {
                           this._direction.y = param5;
                           if(_loc7_ || Boolean(param2))
                           {
                              this._substract.x = param2;
                              if(!(_loc6_ && Boolean(param3)))
                              {
                                 this._substract.y = param3;
                                 if(_loc7_ || Boolean(param2))
                                 {
                                 }
                                 addr230:
                                 param1.cellChanged();
                                 addr218:
                              }
                           }
                           this._direction = this._direction.subtract(this._substract);
                           if(_loc7_)
                           {
                           }
                           addr148:
                           §§push(this._direction.x == param1.currentDirection.x);
                           if(!(_loc6_ && Boolean(param3)))
                           {
                              §§push(!§§pop());
                              if(_loc7_ || Boolean(param3))
                              {
                              }
                              addr197:
                              if(!§§pop())
                              {
                                 if(!(_loc6_ && Boolean(param1)))
                                 {
                                    addr212:
                                    param1.currentDirection = this._direction;
                                    if(_loc6_)
                                    {
                                    }
                                 }
                              }
                              §§goto(addr218);
                           }
                           if(!§§pop())
                           {
                              if(_loc7_)
                              {
                                 §§pop();
                                 if(_loc7_ || Boolean(this))
                                 {
                                 }
                                 §§goto(addr212);
                              }
                           }
                           §§goto(addr197);
                        }
                        if(param1.currentDirection)
                        {
                           if(!_loc6_)
                           {
                              §§goto(addr148);
                           }
                        }
                        else
                        {
                           param1.currentDirection = this._direction;
                           if(_loc7_ || Boolean(param1))
                           {
                              §§goto(addr230);
                           }
                        }
                     }
                     addr80:
                     §§pop().y = §§pop();
                     if(_loc7_)
                     {
                        §§goto(addr83);
                     }
                     §§goto(addr230);
                  }
                  §§goto(addr80);
                  §§push(param5);
               }
               §§push(this._direction.y == param1.currentDirection.y);
               if(_loc7_ || Boolean(param3))
               {
               }
               §§goto(addr197);
            }
            §§goto(addr49);
            §§push(param3);
         }
      }
      
      public function stopWalk() : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc1_:Object = null;
         if(!_loc4_)
         {
            this._started = false;
         }
         var _loc2_:int = 0;
         for(_loc1_ in this._tweenDictionary)
         {
            if(!(_loc4_ && Boolean(_loc2_)))
            {
               this.stopWalker(_loc1_ as IWalker);
            }
         }
      }
      
      public function stopWalker(param1:IWalker) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:TimelineLite = this._tweenDictionary[param1];
         if(_loc3_)
         {
            this.destructor(_loc2_,param1);
         }
      }
      
      public function pauseWalker(param1:IWalker) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:TimelineLite = this._tweenDictionary[param1];
         if(!(_loc3_ && _loc3_))
         {
            _loc2_.pause();
            if(_loc4_)
            {
               param1.pausePath();
            }
         }
      }
      
      public function resumeWalker(param1:IWalker) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:TimelineLite = this._tweenDictionary[param1];
         if(_loc3_)
         {
            _loc2_.resume();
            if(_loc3_ || Boolean(this))
            {
               param1.resumePath();
            }
         }
      }
      
      public function get tweenDictionary() : Dictionary
      {
         return this._tweenDictionary;
      }
      
      public function get started() : Boolean
      {
         return this._started;
      }
      
      private function destructor(param1:TimelineLite, param2:IWalker) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_ || Boolean(param2))
         {
            §§push(Boolean(param1));
            if(!(_loc4_ && _loc3_))
            {
               if(§§pop())
               {
                  if(!(_loc4_ && Boolean(this)))
                  {
                     §§pop();
                     if(!_loc4_)
                     {
                        §§push(Boolean(param2));
                        if(_loc4_)
                        {
                        }
                     }
                     addr86:
                     TweenMax.killTweensOf(param2);
                     §§goto(addr124);
                  }
                  §§pop();
                  if(_loc4_)
                  {
                  }
                  addr124:
                  if(_loc3_ || Boolean(param1))
                  {
                     this._tweenDictionary[param2] = null;
                     addr96:
                     if(_loc3_ || _loc3_)
                     {
                        addr115:
                        §§push(delete this._tweenDictionary[param2]);
                     }
                  }
                  param1 = null;
                  return;
               }
            }
            if(§§pop())
            {
               if(_loc3_)
               {
                  param2.removeEventListener(PathEvent.PATH_PAUSED,this.handlePathPaused);
                  if(_loc3_ || Boolean(param2))
                  {
                     param2.removeEventListener(PathEvent.PATH_RESUMED,this.handlePathResumed);
                     if(_loc3_ || Boolean(param1))
                     {
                        param1.killTweensOf(param2);
                        if(!_loc4_)
                        {
                           §§goto(addr86);
                        }
                        §§goto(addr96);
                     }
                     §§goto(addr86);
                  }
               }
               §§goto(addr115);
            }
            §§goto(addr86);
         }
         param1.kill();
         §§goto(addr86);
      }
      
      public function runPath(param1:IWalker) : void
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc2_:TimelineLite = null;
         if(_loc6_)
         {
            if(!param1.path)
            {
               if(_loc6_ || Boolean(_loc2_))
               {
                  return;
               }
            }
            else if(param1.path.length <= 1)
            {
               if(!(_loc5_ && Boolean(_loc2_)))
               {
                  return;
               }
            }
         }
         var _loc3_:Number = PathWalkManager.instance.terrain.tileSize;
         _loc2_ = new TimelineLite({
            "onComplete":this.handlePathComplete,
            "onCompleteParams":[param1],
            "roundProps":true
         });
         §§push(_loc3_);
         if(!_loc5_)
         {
            §§push(§§pop() / param1.speed);
            if(_loc6_ || Boolean(param1))
            {
            }
            addr78:
            var _loc4_:* = §§pop();
            while(true)
            {
               if(!(param1.path.length - 1))
               {
                  if(_loc6_ || Boolean(this))
                  {
                     param1.path.shift();
                     if(_loc6_)
                     {
                        break;
                     }
                     addr169:
                     _loc2_.play();
                     if(_loc6_)
                     {
                        if(param1.paused)
                        {
                           if(_loc5_ && Boolean(this))
                           {
                           }
                        }
                        §§goto(addr185);
                     }
                  }
               }
               else
               {
                  _loc2_.append(this.getSingleTileAnimation(param1,_loc4_,_loc3_));
                  if(_loc5_ && Boolean(_loc3_))
                  {
                     break;
                  }
                  param1.path.shift();
                  if(_loc6_ || Boolean(_loc2_))
                  {
                     continue;
                  }
               }
               addr183:
               _loc2_.pause();
               §§goto(addr185);
            }
            param1.addEventListener(PathEvent.PATH_PAUSED,this.handlePathPaused);
            if(!(_loc5_ && Boolean(this)))
            {
               param1.addEventListener(PathEvent.PATH_RESUMED,this.handlePathResumed);
               if(_loc6_ || Boolean(_loc3_))
               {
               }
               addr185:
               return;
            }
            this._tweenDictionary[param1] = _loc2_;
            if(_loc6_)
            {
               §§goto(addr169);
            }
            §§goto(addr183);
         }
         §§goto(addr78);
         §§push(§§pop());
      }
      
      private function handlePathPaused(param1:PathEvent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:TimelineLite = this._tweenDictionary[param1.target];
         if(_loc4_ || Boolean(_loc2_))
         {
            _loc2_.pause();
         }
      }
      
      private function handlePathResumed(param1:PathEvent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:TimelineLite = this._tweenDictionary[param1.target];
         if(_loc4_ || _loc3_)
         {
            _loc2_.resume();
         }
      }
      
      private function getSingleTileAnimation(param1:IWalker, param2:Number, param3:int) : TweenMax
      {
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         var _loc4_:Object = {
            "x":param1.path[0].x * param3,
            "y":param1.path[0].y * param3,
            "ease":Linear.easeNone
         };
         var _loc5_:Object = {
            "x":param1.path[1].x * param3,
            "y":param1.path[1].y * param3,
            "ease":Linear.easeNone,
            "onStart":this.handleCellChanged,
            "onStartParams":[param1,param1.path[0].x,param1.path[0].y,param1.path[1].x,param1.path[1].y]
         };
         if(!(_loc7_ && Boolean(this)))
         {
            if(param1 is FriendlyWalker)
            {
               if(_loc6_)
               {
               }
            }
            §§goto(addr116);
         }
         _loc5_.onUpdate = (param1 as FriendlyWalker).cellUpdate;
         addr116:
         return TweenMax.fromTo(param1,param2,_loc4_,_loc5_);
      }
   }
}

