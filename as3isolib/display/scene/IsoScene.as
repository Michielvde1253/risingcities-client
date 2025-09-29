package as3isolib.display.scene
{
   import as3isolib.bounds.IBounds;
   import as3isolib.bounds.SceneBounds;
   import as3isolib.core.IIsoDisplayObject;
   import as3isolib.core.IsoContainer;
   import as3isolib.core.as3isolib_internal;
   import as3isolib.data.INode;
   import as3isolib.display.renderers.DefaultSceneLayoutRenderer;
   import as3isolib.display.renderers.ISceneLayoutRenderer;
   import as3isolib.display.renderers.ISceneRenderer;
   import as3isolib.events.IsoEvent;
   import flash.display.DisplayObjectContainer;
   import mx.core.ClassFactory;
   import mx.core.IFactory;
   
   use namespace as3isolib_internal;
   
   public class IsoScene extends IsoContainer implements IIsoScene
   {
      private var _isoBounds:IBounds;
      
      protected var host:DisplayObjectContainer;
      
      protected var invalidatedChildrenArray:Array;
      
      public var layoutEnabled:Boolean = true;
      
      private var bLayoutIsFactory:Boolean = true;
      
      private var layoutObject:Object;
      
      public var stylingEnabled:Boolean = true;
      
      private var styleRendererFactories:Vector.<IFactory>;
      
      public function IsoScene()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && Boolean(this)))
         {
            this.invalidatedChildrenArray = [];
            if(_loc2_)
            {
            }
            §§goto(addr66);
         }
         this.styleRendererFactories = new Vector.<IFactory>();
         if(_loc1_ || _loc2_)
         {
            super();
            if(!(_loc2_ && _loc2_))
            {
               this.layoutObject = new ClassFactory(DefaultSceneLayoutRenderer);
            }
         }
         addr66:
      }
      
      public function get isoBounds() : IBounds
      {
         return new SceneBounds(this);
      }
      
      public function get hostContainer() : DisplayObjectContainer
      {
         return this.host;
      }
      
      public function set hostContainer(param1:DisplayObjectContainer) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            §§push(Boolean(param1));
            if(!_loc3_)
            {
               §§push(§§pop());
               if(_loc2_)
               {
                  if(§§pop())
                  {
                     if(_loc2_ || _loc2_)
                     {
                        §§pop();
                        if(!_loc3_)
                        {
                           §§push(this.host == param1);
                           if(_loc2_ || Boolean(this))
                           {
                           }
                        }
                        addr133:
                        if(this.host)
                        {
                           if(_loc2_ || Boolean(param1))
                           {
                              this.host.addChild(container);
                              if(_loc2_ || _loc2_)
                              {
                                 as3isolib_internal::ownerObject = this.host;
                                 if(!(_loc3_ && Boolean(this)))
                                 {
                                    addr172:
                                    as3isolib_internal::parentNode = null;
                                 }
                              }
                           }
                        }
                        §§goto(addr175);
                     }
                     §§push(!§§pop());
                     if(_loc3_ && _loc2_)
                     {
                     }
                     addr94:
                     if(§§pop())
                     {
                        if(!_loc3_)
                        {
                           this.host.removeChild(container);
                           if(_loc2_)
                           {
                           }
                           §§goto(addr172);
                        }
                        addr103:
                        as3isolib_internal::ownerObject = null;
                        if(_loc2_)
                        {
                        }
                        §§goto(addr172);
                     }
                     else if(hasParent)
                     {
                        if(_loc2_ || Boolean(param1))
                        {
                           parent.removeChild(this);
                           if(_loc2_ || _loc2_)
                           {
                           }
                        }
                        §§goto(addr172);
                     }
                  }
                  if(§§pop())
                  {
                     if(!_loc3_)
                     {
                        §§push(Boolean(this.host));
                        if(_loc3_ && Boolean(param1))
                        {
                        }
                        §§goto(addr94);
                     }
                     §§goto(addr103);
                  }
                  §§goto(addr175);
               }
               addr66:
               if(§§pop())
               {
                  if(!(_loc3_ && Boolean(this)))
                  {
                     §§pop();
                     if(!(_loc3_ && _loc2_))
                     {
                        §§push(this.host.contains(container));
                     }
                     addr175:
                     return;
                  }
               }
               §§goto(addr94);
            }
            §§goto(addr66);
            §§push(§§pop());
         }
         this.host = param1;
         if(_loc2_)
         {
            §§goto(addr133);
         }
         §§goto(addr172);
      }
      
      public function get invalidatedChildren() : Array
      {
         return this.invalidatedChildrenArray;
      }
      
      override public function addChildAt(param1:INode, param2:uint) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!(_loc3_ && Boolean(param1)))
         {
            if(!(param1 is IIsoDisplayObject))
            {
               throw new Error("parameter child is not of type IIsoDisplayObject");
            }
            if(!(_loc3_ && _loc3_))
            {
               super.addChildAt(param1,param2);
               if(_loc3_ && _loc3_)
               {
               }
               addr70:
               as3isolib_internal::bIsInvalidated = true;
               if(_loc4_)
               {
                  addr75:
               }
            }
            param1.addEventListener(IsoEvent.INVALIDATE,this.child_invalidateHandler);
            if(_loc4_ || Boolean(this))
            {
               §§goto(addr70);
            }
            §§goto(addr75);
         }
      }
      
      override public function setChildIndex(param1:INode, param2:uint) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_)
         {
            super.setChildIndex(param1,param2);
            if(!_loc3_)
            {
               as3isolib_internal::bIsInvalidated = true;
            }
         }
      }
      
      override public function removeChildByID(param1:String) : INode
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:INode = super.removeChildByID(param1);
         if(!_loc3_)
         {
            if(_loc2_)
            {
               if(_loc4_ || _loc3_)
               {
               }
               addr45:
               as3isolib_internal::bIsInvalidated = true;
            }
            §§goto(addr48);
         }
         _loc2_.removeEventListener(IsoEvent.INVALIDATE,this.child_invalidateHandler);
         if(!_loc3_)
         {
            §§goto(addr45);
         }
         addr48:
         return _loc2_;
      }
      
      override public function removeAllChildren() : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc1_:INode = null;
         for each(_loc1_ in children)
         {
            if(!_loc5_)
            {
               _loc1_.removeEventListener(IsoEvent.INVALIDATE,this.child_invalidateHandler);
            }
         }
         if(_loc4_)
         {
            super.removeAllChildren();
            if(!_loc5_)
            {
               as3isolib_internal::bIsInvalidated = true;
            }
         }
      }
      
      protected function child_invalidateHandler(param1:IsoEvent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = param1.target;
         if(_loc3_ || Boolean(this))
         {
            §§push(this.invalidatedChildrenArray);
            if(_loc3_)
            {
               addr47:
               if(§§pop().indexOf(_loc2_) == -1)
               {
                  if(_loc3_)
                  {
                     §§push(this.invalidatedChildrenArray);
                  }
               }
               as3isolib_internal::bIsInvalidated = true;
            }
            §§pop().push(_loc2_);
            if(!_loc4_)
            {
               §§goto(addr47);
            }
         }
      }
      
      public function get layoutRenderer() : Object
      {
         return this.layoutObject;
      }
      
      public function set layoutRenderer(param1:Object) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            if(!param1)
            {
               if(!_loc3_)
               {
                  this.layoutObject = new ClassFactory(DefaultSceneLayoutRenderer);
                  if(_loc2_)
                  {
                     this.bLayoutIsFactory = true;
                     if(_loc2_ || Boolean(this))
                     {
                        as3isolib_internal::bIsInvalidated = true;
                        if(_loc2_ || _loc2_)
                        {
                        }
                        §§goto(addr140);
                     }
                     addr133:
                     §§goto(addr140);
                  }
                  addr109:
                  §§goto(addr140);
               }
               §§goto(addr145);
            }
            §§push(Boolean(param1));
            if(!_loc3_)
            {
               if(§§pop())
               {
                  if(!(_loc3_ && _loc3_))
                  {
                     §§pop();
                     if(!_loc3_)
                     {
                        §§push(this.layoutObject == param1);
                        if(!(_loc3_ && _loc2_))
                        {
                           §§push(!§§pop());
                           if(_loc2_ || _loc3_)
                           {
                           }
                           addr101:
                           if(§§pop())
                           {
                              if(_loc3_)
                              {
                              }
                              §§goto(addr109);
                           }
                           else
                           {
                              §§push(param1 is ISceneLayoutRenderer);
                           }
                           addr145:
                           as3isolib_internal::bIsInvalidated = true;
                           §§goto(addr140);
                        }
                     }
                     §§goto(addr140);
                  }
               }
               if(§§pop())
               {
                  if(_loc2_ || _loc3_)
                  {
                     §§push(param1 is IFactory);
                     if(_loc2_)
                     {
                        §§goto(addr101);
                     }
                  }
                  addr128:
                  this.bLayoutIsFactory = false;
                  if(_loc2_)
                  {
                     §§goto(addr133);
                  }
               }
               §§goto(addr140);
            }
            if(!§§pop())
            {
               throw new Error("value for layoutRenderer is not of type IFactory or ISceneLayoutRenderer");
            }
            if(!(_loc3_ && _loc2_))
            {
               §§goto(addr128);
            }
            §§goto(addr145);
         }
         this.bLayoutIsFactory = true;
         if(!_loc3_)
         {
            §§goto(addr109);
         }
         else
         {
            §§goto(addr128);
         }
      }
      
      public function get styleRenderers() : Array
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc2_:IFactory = null;
         var _loc1_:Array = [];
         for each(_loc2_ in this.styleRendererFactories)
         {
            if(_loc6_)
            {
               _loc1_.push(_loc2_);
            }
         }
         return _loc1_;
      }
      
      public function set styleRenderers(param1:Array) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            if(param1)
            {
               if(_loc3_ || _loc3_)
               {
               }
            }
            else
            {
               this.styleRendererFactories = null;
               if(!_loc2_)
               {
                  addr60:
                  as3isolib_internal::bIsInvalidated = true;
               }
            }
            §§goto(addr63);
         }
         this.styleRendererFactories = Vector.<IFactory>(param1);
         if(!(_loc2_ && _loc3_))
         {
            §§goto(addr60);
         }
         addr63:
      }
      
      public function invalidateScene() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            as3isolib_internal::bIsInvalidated = true;
         }
      }
      
      override protected function renderLogic(param1:Boolean = true) : void
      {
         var _loc7_:Boolean = false;
         var _loc8_:Boolean = true;
         var _loc2_:ISceneRenderer = null;
         var _loc3_:IFactory = null;
         var _loc4_:ISceneLayoutRenderer = null;
         if(_loc8_)
         {
            super.renderLogic(param1);
            if(_loc7_ && Boolean(_loc2_))
            {
            }
            addr61:
            §§push(this.bLayoutIsFactory);
            if(_loc8_)
            {
               if(§§pop())
               {
                  if(!_loc7_)
                  {
                     _loc4_ = IFactory(this.layoutObject).newInstance();
                     if(_loc8_ || Boolean(_loc3_))
                     {
                     }
                     §§goto(addr103);
                  }
                  mainContainer.graphics.clear();
                  §§goto(addr138);
               }
               else
               {
                  _loc4_ = ISceneLayoutRenderer(this.layoutObject);
               }
               if(_loc4_)
               {
                  if(!_loc7_)
                  {
                     _loc4_.renderScene(this);
                  }
               }
               addr103:
               §§push(this.stylingEnabled);
               if(_loc8_)
               {
                  §§push(§§pop());
                  if(!(_loc7_ && param1))
                  {
                     addr115:
                     if(§§pop())
                     {
                        if(_loc8_)
                        {
                        }
                     }
                  }
               }
               §§goto(addr127);
            }
            §§pop();
            if(_loc8_)
            {
               addr122:
               addr127:
               if(§§pop())
               {
                  if(_loc7_ && param1)
                  {
                  }
                  addr138:
                  for each(_loc3_ in this.styleRendererFactories)
                  {
                     _loc2_ = _loc3_.newInstance();
                     if(_loc8_)
                     {
                        if(_loc2_)
                        {
                           if(!_loc7_)
                           {
                              _loc2_.renderScene(this);
                           }
                        }
                     }
                  }
                  if(_loc7_)
                  {
                  }
                  §§goto(addr180);
               }
               as3isolib_internal::bIsInvalidated = false;
               addr180:
               return;
               §§push(this.styleRendererFactories.length > 0);
            }
            §§goto(addr138);
         }
         if(as3isolib_internal::bIsInvalidated)
         {
            if(!(_loc7_ && Boolean(_loc3_)))
            {
               §§push(this.layoutEnabled);
               if(_loc8_ || Boolean(_loc2_))
               {
                  if(§§pop())
                  {
                     if(_loc8_ || param1)
                     {
                        §§goto(addr61);
                     }
                     §§goto(addr138);
                  }
                  §§goto(addr103);
               }
               §§goto(addr115);
            }
            §§goto(addr122);
         }
         §§goto(addr138);
      }
      
      override protected function postRenderLogic() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            this.invalidatedChildrenArray = [];
            if(!_loc2_)
            {
               super.postRenderLogic();
               if(_loc1_ || Boolean(this))
               {
                  this.sceneRendered();
               }
            }
         }
      }
      
      protected function sceneRendered() : void
      {
      }
   }
}

