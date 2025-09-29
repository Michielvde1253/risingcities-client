package net.bigpoint.cityrama.view.field.ground.ui.components
{
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import net.bigpoint.cityrama.model.field.ground.vo.PierObjectVo;
   import net.bigpoint.cityrama.model.field.interfaces.IPlaneObjectVo;
   import net.bigpoint.cityrama.view.field.ui.components.InteractiveObjectEvent;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.BillboardAssetsReferenceHolder;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.SmartObjectContainer;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.managers.EstablishedManagerDefault;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.managers.HitZoneAssistant;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.managers.InformationFloaterManager;
   import net.bigpoint.cityrama.view.field.ui.components.interfaces.IEstablishedManager;
   import net.bigpoint.cityrama.view.field.ui.components.interfaces.IEstablishedManagerImplementation;
   import net.bigpoint.cityrama.view.field.ui.components.interfaces.IInformationFloat;
   import net.bigpoint.cityrama.view.field.ui.components.interfaces.IInformationFloaterManager;
   import net.bigpoint.cityrama.view.field.ui.components.interfaces.IInteraction;
   import net.bigpoint.cityrama.view.field.ui.components.interfaces.IPlaneObject;
   import net.bigpoint.field3d.objects.SpriteMatrixObject3d;
   
   public class PierObject extends SpriteMatrixObject3d implements IPlaneObject, IEstablishedManagerImplementation, IInformationFloat, IInteraction
   {
      private var _pierObjectVo:PierObjectVo;
      
      private var _concreteComposition:Sprite;
      
      protected var _hitzoneContainer:Sprite;
      
      protected var _hitzoneAssistant:HitZoneAssistant;
      
      private var _tolerancePoint:Point;
      
      private var _clickLock:Boolean;
      
      protected var _assetCollection:BillboardAssetsReferenceHolder;
      
      protected var _establishedManager:IEstablishedManager;
      
      protected var _informationFloaterManager:IInformationFloaterManager;
      
      protected var _billboardObjectContainer:SmartObjectContainer;
      
      public function PierObject(param1:BillboardAssetsReferenceHolder, param2:PierObjectVo)
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_ || _loc3_)
         {
            this._concreteComposition = new Sprite();
            if(_loc3_ || Boolean(param1))
            {
               this._hitzoneContainer = new Sprite();
               if(_loc3_)
               {
                  this._billboardObjectContainer = new SmartObjectContainer();
                  if(!_loc4_)
                  {
                     super(this._concreteComposition,param2);
                     if(_loc4_)
                     {
                     }
                     addr98:
                     this.prepareEstablishedManager();
                     if(!(_loc4_ && Boolean(param2)))
                     {
                        this.invalidateEstablishedManager();
                        if(_loc3_)
                        {
                        }
                     }
                     this.prepareInformationFloaterManager();
                     if(!(_loc4_ && Boolean(this)))
                     {
                        addr127:
                        this.addContainer(this._hitzoneContainer,true);
                        if(_loc4_)
                        {
                        }
                     }
                  }
                  this._concreteComposition.mouseEnabled = true;
                  if(_loc3_ || Boolean(param1))
                  {
                     this._hitzoneAssistant = new HitZoneAssistant(this._hitzoneContainer,this._billboardObjectContainer);
                     if(_loc3_ || Boolean(this))
                     {
                        this._pierObjectVo = param2;
                        if(!_loc4_)
                        {
                           this._assetCollection = param1;
                           if(_loc3_ || Boolean(param2))
                           {
                              §§goto(addr98);
                           }
                        }
                        §§goto(addr127);
                     }
                     §§goto(addr98);
                  }
               }
               this._hitzoneContainer.addEventListener(MouseEvent.MOUSE_OVER,this.onMouseRollOver);
               if(_loc4_)
               {
               }
            }
            §§goto(addr147);
         }
         this._hitzoneContainer.mouseEnabled = true;
         addr147:
      }
      
      public function get pierObjectVo() : PierObjectVo
      {
         return this._pierObjectVo;
      }
      
      public function get objectVo() : IPlaneObjectVo
      {
         return this._pierObjectVo;
      }
      
      public function prepareEstablishedManager() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            §§push(this._establishedManager);
            if(_loc1_ || Boolean(this))
            {
               if(§§pop() == null)
               {
                  if(_loc1_)
                  {
                  }
               }
               §§goto(addr74);
            }
            addr66:
            §§pop().prepare(this.pierObjectVo,this._billboardObjectContainer,this._assetCollection.mainAsset);
            §§goto(addr74);
         }
         this.addContainer(this._billboardObjectContainer);
         if(_loc1_ || _loc1_)
         {
            this._establishedManager = new EstablishedManagerDefault();
            if(_loc1_ || _loc2_)
            {
            }
            addr74:
            return;
         }
         §§goto(addr66);
         §§push(this._establishedManager);
      }
      
      public function invalidateEstablishedManager() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || Boolean(this))
         {
            this._establishedManager.invalidate();
         }
      }
      
      protected function addContainer(param1:Sprite, param2:Boolean = false, param3:Boolean = false) : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         if(_loc5_)
         {
            param1.mouseChildren = param3;
            if(_loc4_)
            {
            }
            §§goto(addr42);
         }
         param1.mouseEnabled = param2;
         if(!(_loc4_ && Boolean(this)))
         {
            this._concreteComposition.addChild(param1);
         }
         addr42:
      }
      
      public function prepareInformationFloaterManager() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            §§push(this._informationFloaterManager);
            if(!(_loc1_ && _loc1_))
            {
               if(§§pop() == null)
               {
                  if(_loc1_ && _loc2_)
                  {
                  }
               }
               addr47:
               §§push(this._informationFloaterManager);
            }
            §§pop().prepareInformationFloaterManager(this.pierObjectVo,null);
            §§goto(addr53);
         }
         this._informationFloaterManager = new InformationFloaterManager();
         if(_loc2_)
         {
            §§goto(addr47);
         }
         addr53:
      }
      
      public function invalidateInformationFloaterManager(param1:Boolean = false) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || param1)
         {
            this._informationFloaterManager.invalidateInformationFloaterManager(param1);
         }
      }
      
      public function prepareHighlightManager() : void
      {
      }
      
      public function invalidateHighlightManager(param1:String, param2:Boolean = true) : void
      {
      }
      
      private function onMouseMove(param1:MouseEvent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Point = new Point(param1.stageX,param1.stageY);
         if(!_loc3_)
         {
            if(Point.distance(this._tolerancePoint,_loc2_) > 30)
            {
               if(_loc4_)
               {
                  this._clickLock = true;
               }
            }
         }
      }
      
      private function onMouseRollOver(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(this)))
         {
            this._hitzoneContainer.removeEventListener(MouseEvent.MOUSE_OVER,this.onMouseRollOver);
            if(_loc2_)
            {
               this._hitzoneContainer.addEventListener(MouseEvent.MOUSE_DOWN,this.onMouseDown);
               if(_loc2_ || _loc2_)
               {
                  this._hitzoneContainer.addEventListener(MouseEvent.MOUSE_UP,this.onMouseUp);
                  if(_loc2_)
                  {
                     this._hitzoneContainer.addEventListener(MouseEvent.MOUSE_OUT,this.onMouseRollOut);
                     if(_loc2_ || _loc2_)
                     {
                     }
                  }
                  §§goto(addr94);
               }
            }
            this._hitzoneContainer.removeEventListener(MouseEvent.CLICK,this.onMouseClick);
            if(!(_loc3_ && Boolean(param1)))
            {
               §§goto(addr94);
            }
         }
         this.dispatchRollOver();
         addr94:
         this._hitzoneContainer.addEventListener(MouseEvent.CLICK,this.onMouseClick);
         if(_loc3_)
         {
         }
      }
      
      public function dispatchRollOver(param1:Boolean = false) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:InteractiveObjectEvent = new InteractiveObjectEvent(InteractiveObjectEvent.ON_INTERACTIVE_ROLLOVER,this);
         if(!(_loc4_ && _loc3_))
         {
            _loc2_.iconEvent = param1;
            if(!_loc4_)
            {
               dispatchEvent(_loc2_);
            }
         }
      }
      
      public function dispatchMouseClick() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            dispatchEvent(new InteractiveObjectEvent(InteractiveObjectEvent.ON_INTERACTIVE_CLICK,this));
         }
      }
      
      private function onMouseRollOut(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc2_))
         {
            this._hitzoneContainer.addEventListener(MouseEvent.MOUSE_OVER,this.onMouseRollOver);
            if(_loc2_ || _loc2_)
            {
            }
            §§goto(addr82);
         }
         this._hitzoneContainer.removeEventListener(MouseEvent.MOUSE_DOWN,this.onMouseDown);
         if(_loc2_ || Boolean(this))
         {
            this._hitzoneContainer.removeEventListener(MouseEvent.MOUSE_UP,this.onMouseUp);
            if(_loc2_)
            {
               this._hitzoneContainer.removeEventListener(MouseEvent.MOUSE_OUT,this.onMouseRollOut);
               if(_loc2_)
               {
                  this.dispatchRollOut();
               }
            }
         }
         addr82:
      }
      
      public function restEventListener() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            this.onMouseRollOut(null);
         }
      }
      
      public function dispatchRollOut() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && Boolean(this)))
         {
            dispatchEvent(new InteractiveObjectEvent(InteractiveObjectEvent.ON_INTERACTIVE_ROLLOUT,this));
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
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this._tolerancePoint = new Point(param1.stageX,param1.stageY);
            if(_loc3_)
            {
            }
            §§goto(addr40);
         }
         this._hitzoneContainer.addEventListener(MouseEvent.MOUSE_MOVE,this.onMouseMove);
         addr40:
      }
      
      private function onMouseClick(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            if(!this._clickLock)
            {
               if(_loc2_)
               {
               }
               §§goto(addr31);
            }
            addr28:
            this._clickLock = false;
            §§goto(addr31);
         }
         this.dispatchMouseClick();
         if(_loc2_)
         {
            this.dispatchRollOut();
            if(_loc2_)
            {
            }
            addr31:
            return;
         }
         §§goto(addr28);
      }
   }
}

