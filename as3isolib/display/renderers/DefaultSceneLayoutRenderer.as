package as3isolib.display.renderers
{
   import as3isolib.core.IsoDisplayObject;
   import as3isolib.core.as3isolib_internal;
   import as3isolib.display.scene.IIsoScene;
   import flash.utils.Dictionary;
   import flash.utils.getTimer;
   
   use namespace as3isolib_internal;
   
   public class DefaultSceneLayoutRenderer implements ISceneLayoutRenderer
   {
      private var depth:uint;
      
      private var visited:Dictionary;
      
      private var scene:IIsoScene;
      
      private var dependency:Dictionary;
      
      private var collisionDetectionFunc:Function = null;
      
      public function DefaultSceneLayoutRenderer()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            this.visited = new Dictionary();
            if(_loc2_)
            {
            }
            §§goto(addr23);
         }
         super();
         addr23:
      }
      
      public function renderScene(param1:IIsoScene) : void
      {
         var _loc16_:Boolean = false;
         var _loc17_:Boolean = true;
         var _loc6_:IsoDisplayObject = null;
         var _loc7_:Array = null;
         var _loc8_:IsoDisplayObject = null;
         var _loc9_:* = NaN;
         var _loc10_:* = NaN;
         var _loc11_:* = NaN;
         var _loc12_:* = 0;
         var _loc13_:IsoDisplayObject = null;
         if(!_loc16_)
         {
            this.scene = param1;
         }
         var _loc2_:uint = uint(getTimer());
         if(!_loc16_)
         {
            this.dependency = new Dictionary();
         }
         var _loc3_:Array = param1.displayListChildren;
         var _loc4_:uint = _loc3_.length;
         var _loc5_:* = 0;
         loop0:
         while(_loc5_ < _loc4_)
         {
            _loc7_ = [];
            _loc8_ = _loc3_[_loc5_];
            §§push(_loc8_.x);
            if(!(_loc16_ && Boolean(_loc2_)))
            {
               §§push(_loc8_.width);
               if(_loc17_ || Boolean(param1))
               {
                  §§push(§§pop() + §§pop());
                  if(_loc16_)
                  {
                  }
                  addr100:
                  _loc9_ = §§pop();
                  if(!_loc16_)
                  {
                     addr117:
                     §§push(_loc8_.y);
                     if(_loc17_)
                     {
                        §§push(_loc8_.length);
                        if(_loc17_)
                        {
                        }
                        addr131:
                        §§push(§§pop() + §§pop());
                        if(!(_loc16_ && Boolean(_loc2_)))
                        {
                           addr139:
                           §§push(§§pop());
                           if(!_loc16_)
                           {
                              addr142:
                              _loc11_ = §§pop();
                              if(_loc17_ || Boolean(_loc3_))
                              {
                              }
                              addr365:
                              §§push(_loc5_);
                              if(_loc17_)
                              {
                                 addr363:
                                 §§push(§§pop() + 1);
                              }
                              _loc5_ = §§pop();
                              continue;
                           }
                        }
                        §§goto(addr365);
                        §§push(§§pop());
                     }
                     _loc10_ = §§pop();
                     if(_loc16_ && Boolean(param1))
                     {
                        continue;
                     }
                     §§push(_loc8_.z);
                     if(!_loc16_)
                     {
                        §§goto(addr131);
                        §§push(_loc8_.height);
                     }
                     §§goto(addr131);
                  }
                  §§push(0);
                  if(!(_loc16_ && Boolean(_loc2_)))
                  {
                     _loc12_ = §§pop();
                     if(!(_loc16_ && Boolean(param1)))
                     {
                        while(true)
                        {
                           §§push(_loc12_);
                           if(!_loc16_)
                           {
                              if(§§pop() >= _loc4_)
                              {
                                 if(_loc16_ && Boolean(param1))
                                 {
                                    continue loop0;
                                 }
                              }
                              else
                              {
                                 _loc13_ = _loc3_[_loc12_];
                                 if(!_loc16_)
                                 {
                                    §§push(this.collisionDetectionFunc);
                                    if(_loc17_)
                                    {
                                       §§push(null);
                                       if(_loc17_ || Boolean(_loc3_))
                                       {
                                          if(§§pop() != §§pop())
                                          {
                                             if(_loc16_)
                                             {
                                             }
                                             addr304:
                                             §§push(_loc5_);
                                             if(_loc17_)
                                             {
                                                addr312:
                                                §§push(§§pop() === _loc12_);
                                                if(_loc17_)
                                                {
                                                   §§push(!§§pop());
                                                }
                                                if(§§pop())
                                                {
                                                   if(!_loc16_)
                                                   {
                                                      addr315:
                                                      _loc7_.push(_loc13_);
                                                      if(!(_loc17_ || Boolean(_loc3_)))
                                                      {
                                                         continue;
                                                      }
                                                   }
                                                }
                                                §§push(_loc12_);
                                                if(!(_loc16_ && Boolean(_loc2_)))
                                                {
                                                   addr334:
                                                   §§push(uint(§§pop() + 1));
                                                }
                                             }
                                             _loc12_ = §§pop();
                                             continue;
                                          }
                                          addr199:
                                          §§push(_loc13_.x);
                                          if(_loc17_)
                                          {
                                             §§push(_loc9_);
                                             if(_loc17_)
                                             {
                                                §§push(§§pop() < §§pop());
                                                if(_loc17_ || Boolean(param1))
                                                {
                                                   §§push(§§pop());
                                                   if(_loc17_ || Boolean(_loc3_))
                                                   {
                                                      if(§§pop())
                                                      {
                                                         if(!(_loc16_ && Boolean(_loc3_)))
                                                         {
                                                            §§pop();
                                                            if(_loc17_ || Boolean(_loc3_))
                                                            {
                                                               §§push(_loc13_.y);
                                                               if(_loc16_)
                                                               {
                                                               }
                                                               addr288:
                                                               §§push(_loc11_);
                                                            }
                                                            §§goto(addr315);
                                                         }
                                                      }
                                                      addr265:
                                                      §§push(§§pop());
                                                      if(_loc16_ && Boolean(this))
                                                      {
                                                      }
                                                      addr298:
                                                      if(§§pop())
                                                      {
                                                         if(!_loc16_)
                                                         {
                                                            addr301:
                                                            §§pop();
                                                            if(!_loc16_)
                                                            {
                                                               §§goto(addr304);
                                                            }
                                                            §§goto(addr315);
                                                         }
                                                      }
                                                   }
                                                   if(§§pop())
                                                   {
                                                      if(!_loc16_)
                                                      {
                                                         §§pop();
                                                         if(_loc17_)
                                                         {
                                                            §§push(_loc13_.z);
                                                            if(!(_loc16_ && Boolean(_loc2_)))
                                                            {
                                                               §§goto(addr288);
                                                            }
                                                            §§goto(addr334);
                                                         }
                                                         §§goto(addr315);
                                                      }
                                                   }
                                                   addr297:
                                                   §§goto(addr298);
                                                   §§push(§§pop());
                                                }
                                                §§goto(addr312);
                                             }
                                             addr289:
                                             §§push(§§pop() < §§pop());
                                             if(!(_loc16_ && Boolean(this)))
                                             {
                                                §§goto(addr297);
                                             }
                                             §§goto(addr312);
                                          }
                                          §§push(_loc10_);
                                          if(!(_loc16_ && Boolean(_loc2_)))
                                          {
                                             §§push(§§pop() < §§pop());
                                             if(_loc17_ || Boolean(this))
                                             {
                                                §§goto(addr265);
                                             }
                                             §§goto(addr301);
                                          }
                                          §§goto(addr289);
                                       }
                                       addr194:
                                       §§pop().call(§§pop(),_loc8_,_loc13_);
                                       if(_loc17_)
                                       {
                                          §§goto(addr199);
                                       }
                                       §§goto(addr315);
                                    }
                                    addr193:
                                    §§goto(addr194);
                                    §§push(null);
                                 }
                                 §§goto(addr193);
                                 §§push(this.collisionDetectionFunc);
                              }
                           }
                           break;
                        }
                        §§goto(addr363);
                     }
                     this.dependency[_loc8_] = _loc7_;
                     if(_loc16_ && Boolean(this))
                     {
                        continue;
                     }
                  }
                  §§goto(addr365);
               }
               §§push(§§pop() + §§pop());
               if(!_loc16_)
               {
                  §§push(§§pop());
                  if(!_loc16_)
                  {
                     §§goto(addr117);
                  }
                  §§goto(addr142);
               }
               §§goto(addr139);
            }
            §§push(§§pop());
            if(!(_loc16_ && Boolean(this)))
            {
               §§goto(addr100);
            }
            §§goto(addr142);
         }
         if(!(_loc16_ && Boolean(_loc2_)))
         {
            this.depth = 0;
            if(_loc17_)
            {
            }
            §§goto(addr436);
         }
         var _loc14_:int = 0;
         if(!_loc16_)
         {
            for each(_loc6_ in _loc3_)
            {
               if(_loc17_ || Boolean(this))
               {
                  if(true === this.visited[_loc6_])
                  {
                     continue;
                  }
                  if(_loc16_ && Boolean(param1))
                  {
                     continue;
                  }
               }
               this.place(_loc6_);
            }
         }
         if(_loc17_ || Boolean(_loc2_))
         {
            §§goto(addr436);
         }
         addr436:
         this.visited = new Dictionary();
      }
      
      private function place(param1:IsoDisplayObject) : void
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc2_:IsoDisplayObject = null;
         if(!(_loc5_ && _loc3_))
         {
            this.visited[param1] = true;
         }
         for each(_loc2_ in this.dependency[param1])
         {
            if(_loc6_)
            {
               if(true !== this.visited[_loc2_])
               {
                  if(_loc6_ || Boolean(param1))
                  {
                     this.place(_loc2_);
                  }
               }
            }
         }
         if(!(_loc5_ && Boolean(this)))
         {
            if(this.depth != param1.depth)
            {
               if(!(_loc5_ && Boolean(_loc2_)))
               {
                  this.scene.setChildIndex(param1,this.depth);
                  if(_loc5_)
                  {
                  }
               }
            }
            var _loc3_:* = this;
            var _loc4_:* = _loc3_.depth + 1;
            if(!_loc5_)
            {
               _loc3_.depth = _loc4_;
            }
         }
      }
      
      public function get collisionDetection() : Function
      {
         return this.collisionDetectionFunc;
      }
      
      public function set collisionDetection(param1:Function) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this.collisionDetectionFunc = param1;
         }
      }
   }
}

