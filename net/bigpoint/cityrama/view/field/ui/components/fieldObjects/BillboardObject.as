package net.bigpoint.cityrama.view.field.ui.components.fieldObjects
{
   import flash.display.DisplayObject;
   import flash.display.Shape;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import net.bigpoint.cityrama.errorHandling.errors.RamaCityError;
   import net.bigpoint.cityrama.model.field.PlayfieldExpansionsProxy;
   import net.bigpoint.cityrama.model.field.vo.BillboardObjectVo;
   import net.bigpoint.cityrama.view.field.ui.components.InteractiveObjectEvent;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.ExpansionFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.managers.AnimationSlotManager;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.managers.BasementViewManager;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.managers.EstablishedManagerDefault;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.managers.HighlightManager;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.managers.HighlightManagerExtended;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.managers.HitZoneAssistant;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.managers.IconStateManager;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.managers.InformationFloaterManager;
   import net.bigpoint.cityrama.view.field.ui.components.interfaces.IAnimationSlot;
   import net.bigpoint.cityrama.view.field.ui.components.interfaces.IAnimationSlotManager;
   import net.bigpoint.cityrama.view.field.ui.components.interfaces.IBasement;
   import net.bigpoint.cityrama.view.field.ui.components.interfaces.IBasementViewManager;
   import net.bigpoint.cityrama.view.field.ui.components.interfaces.IBuildUpManager;
   import net.bigpoint.cityrama.view.field.ui.components.interfaces.IDemolishManager;
   import net.bigpoint.cityrama.view.field.ui.components.interfaces.IEstablishedManager;
   import net.bigpoint.cityrama.view.field.ui.components.interfaces.IEstablishedManagerImplementation;
   import net.bigpoint.cityrama.view.field.ui.components.interfaces.IHighlightManager;
   import net.bigpoint.cityrama.view.field.ui.components.interfaces.IIconState;
   import net.bigpoint.cityrama.view.field.ui.components.interfaces.IIconStateManager;
   import net.bigpoint.cityrama.view.field.ui.components.interfaces.IInformationFloat;
   import net.bigpoint.cityrama.view.field.ui.components.interfaces.IInformationFloaterManager;
   import net.bigpoint.cityrama.view.field.ui.components.interfaces.IInteraction;
   import net.bigpoint.cityrama.view.field.ui.components.interfaces.ILayoutViewManager;
   import net.bigpoint.field3d.objects.SpriteMatrixObject3d;
   import org.puremvc.as3.patterns.facade.Facade;
   
   public class BillboardObject extends SpriteMatrixObject3d implements IAnimationSlot, IInteraction, IIconState, IDemolishManager, IInformationFloat, IBasement, IEstablishedManagerImplementation, ILayoutViewManager
   {
      protected var _animationSlotManager:IAnimationSlotManager;
      
      protected var _assetCollection:BillboardAssetsReferenceHolder;
      
      protected var _establishedManager:IEstablishedManager;
      
      protected var _buildUpManager:IBuildUpManager;
      
      protected var _highlightManager:IHighlightManager;
      
      protected var _iconStateManager:IIconStateManager;
      
      protected var _informationFloaterManager:IInformationFloaterManager;
      
      protected var _basementViewManager:IBasementViewManager;
      
      protected var _timerTicked:int;
      
      protected var _concreteComposition:Sprite;
      
      protected var _billbordObjectContainer:SmartObjectContainer;
      
      protected var _hitzoneContainer:Sprite;
      
      protected var _iconContainer:Sprite;
      
      protected var _hitzoneAssistant:HitZoneAssistant;
      
      private var _tolerancePoint:Point;
      
      private var _clickLock:Boolean;
      
      protected var _productionAnimationContainer:Sprite;
      
      private var _hitzoneOldPos:Point;
      
      private var _hitzoneOld:DisplayObject;
      
      public function BillboardObject(param1:BillboardAssetsReferenceHolder, param2:BillboardObjectVo)
      {
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         var _loc3_:DisplayObject = null;
         if(!_loc7_)
         {
            this._concreteComposition = new Sprite();
            if(_loc6_ || Boolean(this))
            {
               this._billbordObjectContainer = new SmartObjectContainer();
               if(_loc6_ || Boolean(param1))
               {
                  this._hitzoneContainer = new Sprite();
                  if(!(_loc7_ && Boolean(_loc3_)))
                  {
                     this._iconContainer = new Sprite();
                     if(!(_loc7_ && Boolean(_loc3_)))
                     {
                        this._productionAnimationContainer = new Sprite();
                        if(_loc6_ || Boolean(param2))
                        {
                        }
                        addr146:
                        this._hitzoneContainer.addEventListener(MouseEvent.MOUSE_OVER,this.onMouseRollOver);
                        if(_loc7_)
                        {
                        }
                        §§goto(addr196);
                     }
                     addr155:
                     this._iconContainer.addEventListener(MouseEvent.CLICK,this.onMouseClick);
                     if(_loc7_)
                     {
                     }
                     addr196:
                     this.prepareHighlightManager();
                     if(_loc6_ || Boolean(param1))
                     {
                        this.prepareIconStateManager();
                        if(!_loc7_)
                        {
                           this.prepareInformationFloaterManager();
                           if(!_loc7_)
                           {
                              addr213:
                              this.prepareBasementViewManager();
                              if(_loc7_ && Boolean(param1))
                              {
                              }
                           }
                        }
                        §§goto(addr224);
                     }
                     this.prepareAnimationSlotManager();
                     §§goto(addr224);
                  }
                  addr99:
                  this.invalidateEstablishedManager();
                  if(!(_loc7_ && Boolean(param2)))
                  {
                     addr108:
                     this.addContainer(this._hitzoneContainer,true);
                     if(!(_loc7_ && Boolean(param1)))
                     {
                        this.addContainer(this._iconContainer,true);
                        if(!(_loc7_ && Boolean(param1)))
                        {
                           this.addContainer(this._productionAnimationContainer,true);
                           if(_loc6_)
                           {
                           }
                           §§goto(addr146);
                        }
                        §§goto(addr224);
                     }
                  }
                  §§goto(addr155);
               }
               super(this._concreteComposition,param2);
               if(_loc6_)
               {
                  this._hitzoneAssistant = new HitZoneAssistant(this._hitzoneContainer,this._billbordObjectContainer);
                  if(_loc6_)
                  {
                     this._assetCollection = param1;
                     if(_loc6_)
                     {
                        this.prepareEstablishedManager();
                        if(!_loc7_)
                        {
                           §§goto(addr99);
                        }
                        §§goto(addr108);
                     }
                  }
                  addr187:
                  this._productionAnimationContainer.addEventListener(MouseEvent.MOUSE_OVER,this.onIconMouseOver);
                  if(_loc6_)
                  {
                     §§goto(addr146);
                  }
                  §§goto(addr213);
               }
               §§goto(addr224);
            }
            this._iconContainer.addEventListener(MouseEvent.MOUSE_OVER,this.onIconMouseOver);
            if(_loc7_ && Boolean(_loc3_))
            {
            }
            §§goto(addr213);
         }
         this._productionAnimationContainer.addEventListener(MouseEvent.CLICK,this.onMouseClick);
         if(_loc6_)
         {
            §§goto(addr187);
         }
         addr224:
         for each(_loc3_ in this.sprites)
         {
            if(!_loc7_)
            {
               if(!(_loc3_ is Sprite))
               {
                  continue;
               }
               if(_loc7_ && Boolean(param2))
               {
                  continue;
               }
            }
            (_loc3_ as Sprite).mouseEnabled = false;
         }
         if(_loc6_ || Boolean(param2))
         {
            this._hitzoneContainer.mouseEnabled = true;
            if(_loc6_)
            {
               this._iconContainer.mouseEnabled = true;
               if(_loc6_ || Boolean(_loc3_))
               {
               }
            }
            §§goto(addr293);
         }
         this.usePreciseValues = true;
         addr293:
      }
      
      public function changeInteractionstate(param1:Boolean) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this._hitzoneContainer.mouseEnabled = param1;
            if(_loc3_ || _loc2_)
            {
               this._iconContainer.mouseEnabled = param1;
            }
         }
      }
      
      public function prepareEstablishedManager() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc2_)
         {
            §§push(this._establishedManager);
            if(_loc1_ || Boolean(this))
            {
               §§goto(addr91);
            }
            §§pop().prepare(this.billboardObjectVo,this._billbordObjectContainer,this._assetCollection.mainAsset);
            §§goto(addr91);
         }
         if(this._hitzoneAssistant == null)
         {
            if(!(_loc2_ && Boolean(this)))
            {
               throw new RamaCityError("Please instantiate _hitzoneAssistant first");
            }
         }
         else
         {
            §§goto(addr69);
         }
         addr91:
         if(§§pop() == null)
         {
            if(_loc1_ || _loc2_)
            {
            }
            addr69:
            this.addContainer(this._billbordObjectContainer);
            if(!_loc2_)
            {
               this._establishedManager = new EstablishedManagerDefault();
               if(!_loc2_)
               {
                  §§push(this._establishedManager);
               }
            }
         }
      }
      
      public function prepareHighlightManager() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            §§push(this._highlightManager);
            if(!(_loc1_ && _loc2_))
            {
               if(§§pop() == null)
               {
                  if(_loc2_ || Boolean(this))
                  {
                     if(this is ExpansionFieldObject)
                     {
                        if(_loc1_ && _loc2_)
                        {
                        }
                     }
                     else
                     {
                        this._highlightManager = new HighlightManager();
                        if(_loc1_ && Boolean(this))
                        {
                        }
                     }
                     §§goto(addr94);
                  }
                  addr75:
               }
               addr87:
               §§push(this._highlightManager);
            }
            §§pop().prepareHighlightManager(this.billboardObjectVo,this._billbordObjectContainer);
            addr94:
            return;
         }
         this._highlightManager = new HighlightManagerExtended();
         if(_loc2_ || _loc2_)
         {
            §§goto(addr75);
         }
         §§goto(addr87);
      }
      
      public function set iconVisibility(param1:Boolean) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            §§push(this.billboardObjectVo);
            §§push(param1);
            if(!_loc3_)
            {
               §§push(!§§pop());
            }
            §§pop().hideIconsForMoveMode = §§pop();
            if(!(_loc3_ && _loc3_))
            {
               this.invalidateIconStateManager();
            }
         }
      }
      
      public function prepareIconStateManager() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            §§push(this._iconStateManager);
            if(_loc2_ || _loc2_)
            {
               if(§§pop() == null)
               {
                  if(_loc2_ || Boolean(this))
                  {
                  }
                  §§goto(addr63);
               }
               addr54:
               §§push(this._iconStateManager);
            }
            §§pop().prepareIconStateManager(this.billboardObjectVo,this._iconContainer,this._billbordObjectContainer);
            §§goto(addr63);
         }
         this._iconStateManager = new IconStateManager();
         if(!_loc1_)
         {
            §§goto(addr54);
         }
         addr63:
      }
      
      public function prepareInformationFloaterManager() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            §§push(this._informationFloaterManager);
            if(!_loc1_)
            {
               if(§§pop() == null)
               {
                  if(_loc2_)
                  {
                     this._informationFloaterManager = new InformationFloaterManager();
                     if(_loc2_)
                     {
                     }
                  }
                  §§goto(addr44);
               }
            }
            §§goto(addr39);
         }
         addr39:
         §§pop().prepareInformationFloaterManager(this.billboardObjectVo,this._billbordObjectContainer);
         addr44:
         this._informationFloaterManager;
      }
      
      public function prepareBasementViewManager() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            §§push(this._basementViewManager);
            if(_loc2_)
            {
               if(§§pop() == null)
               {
                  if(!_loc1_)
                  {
                     this._basementViewManager = new BasementViewManager();
                     if(_loc2_)
                     {
                     }
                  }
               }
               §§push(this._basementViewManager);
            }
            §§pop().prepareBasementViewManager(this.billboardObjectVo,this._billbordObjectContainer,this._assetCollection);
         }
      }
      
      public function invalidateEstablishedManager() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            this._establishedManager.invalidate();
            if(_loc1_)
            {
            }
            §§goto(addr30);
         }
         if(this._basementViewManager != null)
         {
            if(!_loc1_)
            {
               this.invalidateBasementViewManager(true);
            }
         }
         addr30:
      }
      
      public function invalidateHighlightManager(param1:String, param2:Boolean = true) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc3_:PlayfieldExpansionsProxy = null;
         if(_loc4_)
         {
            §§push(this.billboardObjectVo);
            if(!_loc5_)
            {
               if(!§§pop().isExpansionObject)
               {
                  if(_loc4_ || Boolean(param1))
                  {
                  }
                  addr74:
               }
               else
               {
                  §§push(this.billboardObjectVo);
               }
               §§goto(addr148);
            }
            if(§§pop().expansionObject)
            {
               addr79:
               _loc3_ = Facade.getInstance().retrieveProxy(PlayfieldExpansionsProxy.NAME) as PlayfieldExpansionsProxy;
               if(!(_loc5_ && Boolean(this)))
               {
                  §§push(Boolean(_loc3_));
                  if(_loc4_ || Boolean(param1))
                  {
                     if(§§pop())
                     {
                        if(!_loc5_)
                        {
                           §§pop();
                           if(_loc5_ && Boolean(this))
                           {
                           }
                           addr142:
                           this.billboardObjectVo.expansionObject.invalidateHighlightManager(param1,param2);
                        }
                     }
                     addr134:
                     if(§§pop())
                     {
                        if(!(_loc5_ && param2))
                        {
                           §§goto(addr142);
                        }
                     }
                  }
                  addr133:
                  §§goto(addr134);
                  §§push(§§pop());
               }
               §§push(_loc3_.isBuyableExpansions(this.billboardObjectVo.expansionObject.expansionFieldObjectVo.configOrigin.id));
               if(!_loc5_)
               {
                  §§goto(addr133);
               }
               §§goto(addr134);
            }
            §§goto(addr148);
         }
         this._highlightManager.invalidateHighlightManager(param1,param2);
         if(!(_loc5_ && Boolean(_loc3_)))
         {
            this.x = Math.abs(x);
            if(_loc4_ || Boolean(_loc3_))
            {
               this.y = Math.abs(y);
               if(_loc5_ && Boolean(_loc3_))
               {
               }
               addr148:
               return;
            }
            §§goto(addr79);
         }
         §§goto(addr74);
      }
      
      public function invalidateIconStateManager(param1:Boolean = false) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc3_))
         {
            this._iconStateManager.invalidateIconStateManager(param1);
         }
      }
      
      public function invalidateInformationFloaterManager(param1:Boolean = false) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this._informationFloaterManager.invalidateInformationFloaterManager(param1);
         }
      }
      
      public function invalidateBasementViewManager(param1:Boolean = false) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this._basementViewManager.invalidateBasementViewManager(param1);
         }
      }
      
      public function get billboardObjectVo() : BillboardObjectVo
      {
         return _data as BillboardObjectVo;
      }
      
      protected function addContainer(param1:Sprite, param2:Boolean = false, param3:Boolean = false) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         if(!_loc5_)
         {
            param1.mouseChildren = param3;
            if(_loc4_ || param3)
            {
            }
            §§goto(addr42);
         }
         param1.mouseEnabled = param2;
         if(!(_loc5_ && param2))
         {
            §§goto(addr42);
         }
         addr42:
         this._concreteComposition.addChild(param1);
      }
      
      public function expandHitzone() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Shape = null;
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            if(this._hitzoneContainer.numChildren > 0)
            {
               if(!_loc3_)
               {
                  this._hitzoneOld = this._hitzoneContainer.getChildAt(0);
                  if(_loc3_)
                  {
                  }
                  addr49:
                  _loc1_ = new Shape();
                  if(!(_loc3_ && Boolean(this)))
                  {
                     _loc1_.graphics.beginFill(16711680,0);
                     if(_loc2_ || Boolean(_loc1_))
                     {
                        _loc1_.graphics.drawRect(-250,-250,500,500);
                        if(_loc2_)
                        {
                        }
                     }
                     addr98:
                     this._hitzoneContainer.addChild(_loc1_);
                  }
                  _loc1_.graphics.endFill();
                  if(!(_loc3_ && Boolean(_loc1_)))
                  {
                     §§goto(addr98);
                  }
               }
            }
            return;
         }
         this._hitzoneContainer.removeChildAt(0);
         §§goto(addr49);
      }
      
      public function shrinkHitzone() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            if(this._hitzoneOld)
            {
               addr83:
               if(!_loc2_)
               {
                  §§push(this._hitzoneContainer.numChildren > 0);
                  if(!_loc2_)
                  {
                     if(§§pop())
                     {
                        if(_loc1_ || _loc2_)
                        {
                        }
                     }
                     addr57:
                     if(§§pop())
                     {
                        if(_loc2_ && _loc1_)
                        {
                        }
                     }
                  }
                  §§pop();
                  if(_loc1_)
                  {
                     §§goto(addr57);
                     §§push(this._hitzoneContainer.getChildAt(0) is Shape);
                  }
               }
               this._hitzoneContainer.addChild(this._hitzoneOld);
            }
            §§goto(addr88);
         }
         this._hitzoneContainer.removeChildAt(0);
         if(!(_loc2_ && _loc1_))
         {
            §§goto(addr83);
         }
         addr88:
      }
      
      private function onMouseMove(param1:MouseEvent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Point = new Point(param1.stageX,param1.stageY);
         if(!_loc4_)
         {
            if(Point.distance(this._tolerancePoint,_loc2_) > 30)
            {
               if(_loc3_ || Boolean(_loc2_))
               {
               }
            }
            §§goto(addr47);
         }
         this._clickLock = true;
         addr47:
      }
      
      private function onMouseRollOver(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc2_))
         {
            this._hitzoneContainer.removeEventListener(MouseEvent.MOUSE_OVER,this.onMouseRollOver);
            if(_loc3_ || _loc3_)
            {
               this._hitzoneContainer.addEventListener(MouseEvent.MOUSE_DOWN,this.onMouseDown);
               if(!(_loc2_ && _loc2_))
               {
                  this._hitzoneContainer.addEventListener(MouseEvent.MOUSE_UP,this.onMouseUp);
                  if(!(_loc2_ && Boolean(param1)))
                  {
                     this._hitzoneContainer.addEventListener(MouseEvent.MOUSE_OUT,this.onMouseRollOut);
                     if(_loc3_ || Boolean(param1))
                     {
                        this._hitzoneContainer.removeEventListener(MouseEvent.CLICK,this.onMouseClick);
                        if(_loc3_ || Boolean(param1))
                        {
                        }
                     }
                  }
               }
               addr119:
               this.dispatchRollOver();
            }
            §§goto(addr121);
         }
         this._hitzoneContainer.addEventListener(MouseEvent.CLICK,this.onMouseClick);
         if(!(_loc2_ && _loc3_))
         {
            §§goto(addr119);
         }
         addr121:
      }
      
      private function onIconMouseOver(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this._iconContainer.removeEventListener(MouseEvent.MOUSE_OVER,this.onIconMouseOver);
            if(_loc2_)
            {
               this._iconContainer.addEventListener(MouseEvent.MOUSE_OUT,this.onIconMouseOut);
               if(!(_loc3_ && Boolean(this)))
               {
                  this._productionAnimationContainer.removeEventListener(MouseEvent.MOUSE_OVER,this.onIconMouseOver);
                  if(_loc2_)
                  {
                  }
                  §§goto(addr78);
               }
            }
            §§goto(addr75);
         }
         this._productionAnimationContainer.addEventListener(MouseEvent.MOUSE_OUT,this.onIconMouseOut);
         if(_loc2_ || Boolean(this))
         {
            addr75:
            this.dispatchRollOver(true);
            §§goto(addr78);
         }
         addr78:
      }
      
      private function onIconMouseOut(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            this._iconContainer.removeEventListener(MouseEvent.MOUSE_OUT,this.onIconMouseOut);
            if(_loc3_)
            {
               this._iconContainer.addEventListener(MouseEvent.MOUSE_OVER,this.onIconMouseOver);
               if(_loc3_ || _loc3_)
               {
               }
            }
            this._productionAnimationContainer.addEventListener(MouseEvent.MOUSE_OVER,this.onIconMouseOver);
            if(_loc3_ || Boolean(param1))
            {
               this._productionAnimationContainer.removeEventListener(MouseEvent.MOUSE_OUT,this.onIconMouseOut);
               if(!_loc2_)
               {
                  this.dispatchRollOut(true);
               }
            }
         }
      }
      
      public function dispatchRollOver(param1:Boolean = false) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:InteractiveObjectEvent = new InteractiveObjectEvent(InteractiveObjectEvent.ON_INTERACTIVE_ROLLOVER,this);
         if(_loc4_ || _loc3_)
         {
            _loc2_.iconEvent = param1;
            if(!_loc3_)
            {
               dispatchEvent(_loc2_);
            }
         }
      }
      
      public function dispatchMouseClick() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || Boolean(this))
         {
            if(!this.billboardObjectVo.userInteractionLocked)
            {
               if(_loc1_ || _loc1_)
               {
               }
            }
            §§goto(addr45);
         }
         dispatchEvent(new InteractiveObjectEvent(InteractiveObjectEvent.ON_INTERACTIVE_CLICK,this));
         addr45:
      }
      
      private function onMouseRollOut(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc3_))
         {
            this._hitzoneContainer.addEventListener(MouseEvent.MOUSE_OVER,this.onMouseRollOver);
            if(_loc3_)
            {
               this._hitzoneContainer.removeEventListener(MouseEvent.MOUSE_DOWN,this.onMouseDown);
               if(_loc2_)
               {
               }
               addr81:
               this.dispatchRollOut();
            }
            this._hitzoneContainer.removeEventListener(MouseEvent.MOUSE_UP,this.onMouseUp);
            if(!(_loc2_ && Boolean(this)))
            {
               this._hitzoneContainer.removeEventListener(MouseEvent.MOUSE_OUT,this.onMouseRollOut);
               if(_loc3_ || Boolean(this))
               {
               }
            }
            §§goto(addr81);
         }
      }
      
      public function dispatchRollOut(param1:Boolean = false) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:InteractiveObjectEvent = new InteractiveObjectEvent(InteractiveObjectEvent.ON_INTERACTIVE_ROLLOUT,this);
         if(_loc3_ || param1)
         {
            _loc2_.iconEvent = param1;
            if(_loc3_)
            {
               dispatchEvent(_loc2_);
            }
         }
      }
      
      private function onMouseUp(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this._hitzoneContainer.removeEventListener(MouseEvent.MOUSE_MOVE,this.onMouseMove);
         }
      }
      
      private function onMouseDown(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(param1))
         {
            this._tolerancePoint = new Point(param1.stageX,param1.stageY);
            if(_loc2_ || Boolean(param1))
            {
               this._hitzoneContainer.addEventListener(MouseEvent.MOUSE_MOVE,this.onMouseMove);
            }
         }
      }
      
      private function onMouseClick(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc3_))
         {
            if(!this._clickLock)
            {
               if(_loc2_ || Boolean(param1))
               {
                  this.dispatchMouseClick();
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr48);
            }
            §§goto(addr45);
         }
         this.dispatchRollOut();
         if(_loc2_)
         {
            addr45:
            this._clickLock = false;
            §§goto(addr48);
         }
         addr48:
      }
      
      public function prepareAnimationSlotManager() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            §§push(this._animationSlotManager);
            if(_loc2_)
            {
               if(§§pop() == null)
               {
                  if(_loc1_)
                  {
                  }
               }
               addr42:
               §§push(this._animationSlotManager);
            }
            §§pop().prepareAnimationSlotManager(this.billboardObjectVo,this._billbordObjectContainer,this._productionAnimationContainer);
            §§goto(addr51);
         }
         this._animationSlotManager = new AnimationSlotManager();
         if(!(_loc1_ && Boolean(this)))
         {
            §§goto(addr42);
         }
         addr51:
      }
      
      public function invalidateAnimationSlotManager() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc2_)
         {
            this._animationSlotManager.invalidateAnimationSlotManager();
         }
      }
   }
}

