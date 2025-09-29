package as3isolib.core
{
   import as3isolib.data.INode;
   import as3isolib.data.Node;
   import as3isolib.events.IsoEvent;
   import eDpLib.events.ProxyEvent;
   import flash.display.DisplayObjectContainer;
   import flash.display.Sprite;
   import flash.events.Event;
   
   use namespace as3isolib_internal;
   
   public class IsoContainer extends Node implements IIsoContainer
   {
      protected var bIncludeInLayout:Boolean = true;
      
      protected var includeInLayoutChanged:Boolean = false;
      
      protected var displayListChildrenArray:Vector.<IIsoContainer>;
      
      private var bAddedToDisplayList:Boolean;
      
      private var bAddedToStage:Boolean;
      
      as3isolib_internal var bIsInvalidated:Boolean;
      
      protected var mainContainer:Sprite;
      
      public function IsoContainer()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            this.displayListChildrenArray = new Vector.<IIsoContainer>();
            if(!(_loc1_ && _loc2_))
            {
               super();
               if(!(_loc1_ && Boolean(this)))
               {
                  addEventListener(IsoEvent.CHILD_ADDED,this.child_changeHandler);
                  if(_loc2_ || _loc1_)
                  {
                  }
                  addr82:
                  proxyTarget = this.mainContainer;
               }
               addEventListener(IsoEvent.CHILD_REMOVED,this.child_changeHandler);
               if(_loc2_ || Boolean(this))
               {
               }
               §§goto(addr82);
            }
            this.createChildren();
            if(!_loc1_)
            {
               §§goto(addr82);
            }
         }
      }
      
      public function get includeInLayout() : Boolean
      {
         return this.bIncludeInLayout;
      }
      
      public function set includeInLayout(param1:Boolean) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && param1))
         {
            if(this.bIncludeInLayout != param1)
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr41);
         }
         this.bIncludeInLayout = param1;
         if(!_loc3_)
         {
            this.includeInLayoutChanged = true;
         }
         addr41:
      }
      
      public function get displayListChildren() : Array
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         var _loc2_:IIsoContainer = null;
         var _loc1_:Array = [];
         for each(_loc2_ in this.displayListChildrenArray)
         {
            if(!_loc6_)
            {
               _loc1_.push(_loc2_);
            }
         }
         return _loc1_;
      }
      
      override public function addChildAt(param1:INode, param2:uint) : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc3_:DisplayObjectContainer = null;
         if(_loc5_)
         {
            if(!(param1 is IIsoContainer))
            {
               throw new Error("parameter child does not implement IContainer.");
            }
            if(_loc5_ || Boolean(param1))
            {
               super.addChildAt(param1,param2);
               if(_loc5_ || Boolean(param2))
               {
                  if(IIsoContainer(param1).includeInLayout)
                  {
                     if(_loc5_ || Boolean(_loc3_))
                     {
                     }
                     addr59:
                     §§push(param2);
                     if(!(_loc4_ && Boolean(this)))
                     {
                        if(§§pop() > this.mainContainer.numChildren)
                        {
                           if(_loc5_)
                           {
                           }
                           §§goto(addr160);
                        }
                     }
                     param2 = §§pop();
                     if(_loc4_)
                     {
                     }
                     §§goto(addr160);
                  }
                  §§goto(addr155);
               }
               this.displayListChildrenArray.push(param1);
               if(_loc5_)
               {
                  §§goto(addr59);
               }
            }
            §§goto(addr59);
            §§push(uint(this.mainContainer.numChildren));
         }
         _loc3_ = IIsoContainer(param1).container.parent;
         if(!(_loc4_ && Boolean(param1)))
         {
            §§push(Boolean(_loc3_));
            if(_loc5_)
            {
               if(§§pop())
               {
                  if(_loc5_ || Boolean(param2))
                  {
                  }
               }
               addr124:
               if(§§pop())
               {
                  if(!(_loc4_ && Boolean(param2)))
                  {
                     _loc3_.removeChild(IIsoContainer(param1).container);
                     if(_loc4_)
                     {
                     }
                  }
                  §§goto(addr155);
               }
               this.mainContainer.addChildAt(IIsoContainer(param1).container,param2);
               §§goto(addr155);
            }
            §§pop();
            if(_loc4_)
            {
            }
            addr155:
            addr160:
            return;
         }
         §§push(_loc3_ == this.mainContainer);
         if(_loc5_)
         {
            §§push(!§§pop());
         }
         §§goto(addr124);
      }
      
      override public function setChildIndex(param1:INode, param2:uint) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!(_loc4_ && Boolean(param1)))
         {
            §§push(!param1);
            if(_loc3_)
            {
               §§push(§§pop() is IIsoContainer);
               if(!_loc4_)
               {
                  if(§§pop())
                  {
                     if(_loc3_ || Boolean(param2))
                     {
                        throw new Error("parameter child does not implement IContainer.");
                     }
                  }
                  §§push(param1.hasParent);
                  if(_loc4_ && _loc3_)
                  {
                  }
                  addr80:
                  if(§§pop())
                  {
                     if(_loc3_ || Boolean(param2))
                     {
                        throw new Error("parameter child is not found within node structure.");
                     }
                     addr112:
                     this.mainContainer.setChildIndex(IIsoContainer(param1).container,param2);
                  }
                  else
                  {
                     super.setChildIndex(param1,param2);
                     if(_loc3_)
                     {
                        §§goto(addr112);
                     }
                  }
               }
            }
            §§push(!§§pop());
            if(_loc3_)
            {
               if(!§§pop())
               {
                  if(!_loc4_)
                  {
                     §§pop();
                     if(!_loc4_)
                     {
                        §§push(param1.parent == this);
                        if(_loc3_ || _loc3_)
                        {
                           §§push(!§§pop());
                        }
                     }
                     §§goto(addr112);
                  }
               }
            }
            §§goto(addr80);
         }
      }
      
      override public function removeChildByID(param1:String) : INode
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc3_:* = 0;
         var _loc2_:IIsoContainer = IIsoContainer(super.removeChildByID(param1));
         if(!(_loc5_ && Boolean(param1)))
         {
            §§push(Boolean(_loc2_));
            if(!(_loc5_ && Boolean(_loc3_)))
            {
               if(§§pop())
               {
                  if(_loc4_ || Boolean(param1))
                  {
                     §§pop();
                     if(!(_loc5_ && Boolean(param1)))
                     {
                        §§push(_loc2_.includeInLayout);
                        if(_loc4_)
                        {
                        }
                     }
                     §§goto(addr116);
                  }
                  §§push(§§pop());
               }
            }
            if(§§pop())
            {
               if(!_loc5_)
               {
                  §§push(int(this.displayListChildrenArray.indexOf(_loc2_)));
                  if(!(_loc5_ && Boolean(_loc3_)))
                  {
                     _loc3_ = §§pop();
                     if(_loc4_)
                     {
                     }
                     addr102:
                     this.displayListChildrenArray.splice(_loc3_,1);
                     if(_loc4_)
                     {
                        addr109:
                        this.mainContainer.removeChild(IIsoContainer(_loc2_).container);
                     }
                  }
                  addr86:
                  if(§§pop() > -1)
                  {
                     if(!(_loc5_ && Boolean(_loc3_)))
                     {
                        §§goto(addr102);
                     }
                  }
                  §§goto(addr109);
               }
            }
            addr116:
            return _loc2_;
         }
         §§goto(addr86);
         §§push(_loc3_);
      }
      
      override public function removeAllChildren() : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc1_:IIsoContainer = null;
         var _loc2_:int = 0;
         var _loc3_:* = children;
         for each(_loc1_ in _loc3_)
         {
            if(!(_loc5_ && Boolean(_loc2_)))
            {
               if(!_loc1_.includeInLayout)
               {
                  continue;
               }
               if(!(_loc4_ || Boolean(_loc2_)))
               {
                  continue;
               }
            }
            this.mainContainer.removeChild(_loc1_.container);
         }
         if(!_loc5_)
         {
            this.displayListChildrenArray = new Vector.<IIsoContainer>();
            if(_loc5_ && _loc3_)
            {
            }
            §§goto(addr85);
         }
         super.removeAllChildren();
         addr85:
      }
      
      protected function createChildren() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            this.mainContainer = new Sprite();
            if(_loc1_)
            {
            }
            §§goto(addr24);
         }
         this.attachMainContainerEventListeners();
         addr24:
      }
      
      protected function attachMainContainerEventListeners() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            if(this.mainContainer)
            {
               if(_loc1_ || Boolean(this))
               {
                  this.mainContainer.addEventListener(Event.ADDED,this.mainContainer_addedHandler,false,0,true);
                  if(_loc1_ || _loc1_)
                  {
                  }
                  addr85:
                  this.mainContainer.addEventListener(Event.REMOVED_FROM_STAGE,this.mainContainer_removedFromStageHandler,false,0,true);
               }
               this.mainContainer.addEventListener(Event.ADDED_TO_STAGE,this.mainContainer_addedToStageHandler,false,0,true);
               if(!_loc2_)
               {
                  this.mainContainer.addEventListener(Event.REMOVED,this.mainContainer_removedHandler,false,0,true);
                  if(_loc1_ || _loc1_)
                  {
                  }
               }
               §§goto(addr85);
            }
         }
      }
      
      public function get isAddedToDisplay() : Boolean
      {
         return this.bAddedToDisplayList;
      }
      
      public function get isAddedToStage() : Boolean
      {
         return this.bAddedToStage;
      }
      
      private function mainContainer_addedHandler(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this.bAddedToDisplayList = true;
         }
      }
      
      private function mainContainer_addedToStageHandler(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc2_)
         {
            this.bAddedToStage = true;
         }
      }
      
      private function mainContainer_removedHandler(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.bAddedToDisplayList = false;
         }
      }
      
      private function mainContainer_removedFromStageHandler(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc2_))
         {
            this.bAddedToStage = false;
         }
      }
      
      public function get isInvalidated() : Boolean
      {
         return this.as3isolib_internal::bIsInvalidated;
      }
      
      public function render(param1:Boolean = true) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.preRenderLogic();
            if(_loc3_ && param1)
            {
            }
            §§goto(addr31);
         }
         this.renderLogic(param1);
         if(_loc2_)
         {
            this.postRenderLogic();
         }
         addr31:
      }
      
      protected function preRenderLogic() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            this.dispatchEvent(new IsoEvent(IsoEvent.RENDER));
         }
      }
      
      protected function renderLogic(param1:Boolean = true) : void
      {
         var _loc7_:Boolean = false;
         var _loc8_:Boolean = true;
         var _loc2_:IIsoContainer = null;
         var _loc3_:* = 0;
         var _loc4_:IIsoContainer = null;
         if(_loc8_ || Boolean(_loc3_))
         {
            §§push(this.includeInLayoutChanged);
            if(!(_loc7_ && Boolean(_loc2_)))
            {
               §§push(§§pop());
               if(!_loc7_)
               {
                  if(§§pop())
                  {
                     if(_loc8_)
                     {
                     }
                  }
               }
               §§goto(addr62);
            }
            §§pop();
            if(_loc8_ || param1)
            {
               §§push(Boolean(as3isolib_internal::parentNode));
               if(!(_loc7_ && Boolean(_loc2_)))
               {
                  addr62:
                  if(§§pop())
                  {
                     if(!(_loc7_ && param1))
                     {
                        addr70:
                        _loc2_ = IIsoContainer(as3isolib_internal::parentNode);
                        if(_loc8_ || Boolean(_loc3_))
                        {
                           §§push(_loc2_.displayListChildren);
                           if(!(_loc7_ && Boolean(_loc2_)))
                           {
                              §§push(int(§§pop().indexOf(this)));
                              if(!(_loc7_ && Boolean(_loc3_)))
                              {
                                 _loc3_ = §§pop();
                                 if(_loc8_)
                                 {
                                    §§push(this.bIncludeInLayout);
                                    if(_loc8_ || Boolean(this))
                                    {
                                       addr183:
                                       if(§§pop())
                                       {
                                          if(_loc8_ || Boolean(_loc3_))
                                          {
                                             §§push(_loc3_);
                                             if(_loc8_)
                                             {
                                                §§push(-1);
                                                if(_loc8_ || Boolean(_loc3_))
                                                {
                                                   if(§§pop() == §§pop())
                                                   {
                                                      if(!(_loc7_ && Boolean(this)))
                                                      {
                                                         §§push(_loc2_.displayListChildren);
                                                         if(_loc7_)
                                                         {
                                                            addr173:
                                                            §§pop().splice(_loc3_,1);
                                                            if(_loc8_ || Boolean(this))
                                                            {
                                                            }
                                                         }
                                                      }
                                                      addr190:
                                                      this.includeInLayoutChanged = false;
                                                   }
                                                }
                                             }
                                             addr168:
                                             if(§§pop() >= §§pop())
                                             {
                                                if(!_loc7_)
                                                {
                                                   addr171:
                                                   §§goto(addr173);
                                                   §§push(_loc2_.displayListChildren);
                                                }
                                             }
                                          }
                                       }
                                       else
                                       {
                                          §§push(this.bIncludeInLayout);
                                       }
                                       this.mainContainer.visible = this.bIncludeInLayout;
                                       if(_loc8_)
                                       {
                                          §§goto(addr190);
                                       }
                                    }
                                    if(!§§pop())
                                    {
                                       if(_loc8_ || Boolean(this))
                                       {
                                          §§push(_loc3_);
                                       }
                                       §§goto(addr171);
                                    }
                                    §§goto(addr183);
                                 }
                                 addr155:
                                 §§goto(addr183);
                              }
                              §§goto(addr168);
                              §§push(0);
                           }
                           §§pop().push(this);
                           if(!_loc7_)
                           {
                              §§goto(addr155);
                           }
                           §§goto(addr190);
                        }
                     }
                  }
                  §§goto(addr194);
               }
               addr194:
               if(param1)
               {
               }
               return;
            }
            §§goto(addr70);
         }
         for each(_loc4_ in children)
         {
            if(!(_loc7_ && Boolean(_loc2_)))
            {
               this.renderChild(_loc4_);
            }
         }
         §§goto(addr62);
      }
      
      protected function postRenderLogic() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            this.dispatchEvent(new IsoEvent(IsoEvent.RENDER_COMPLETE));
         }
      }
      
      protected function renderChild(param1:IIsoContainer) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            param1.render(true);
         }
      }
      
      protected function child_changeHandler(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this.as3isolib_internal::bIsInvalidated = true;
         }
      }
      
      override public function dispatchEvent(param1:Event) : Boolean
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(param1)))
         {
            if(param1.bubbles)
            {
               if(_loc3_)
               {
                  return proxyTarget.dispatchEvent(new ProxyEvent(this,param1));
               }
            }
         }
         return super.dispatchEvent(param1);
      }
      
      public function get depth() : int
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            if(this.mainContainer.parent)
            {
               if(_loc1_ || _loc1_)
               {
               }
            }
            return -1;
         }
         return this.mainContainer.parent.getChildIndex(this.mainContainer);
      }
      
      public function get container() : Sprite
      {
         return this.mainContainer;
      }
   }
}

