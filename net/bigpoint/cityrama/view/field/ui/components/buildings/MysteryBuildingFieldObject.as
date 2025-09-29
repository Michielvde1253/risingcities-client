package net.bigpoint.cityrama.view.field.ui.components.buildings
{
   import net.bigpoint.cityrama.errorHandling.errors.RamaCityError;
   import net.bigpoint.cityrama.model.field.interfaces.ITimerInterest;
   import net.bigpoint.cityrama.model.field.vo.MysteryBuildingObjectVo;
   import net.bigpoint.cityrama.view.field.ui.components.event.BuildingObjectEvent;
   import net.bigpoint.cityrama.view.field.ui.components.event.ManagerEvent;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.BillboardAssetsReferenceHolder;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.BillboardObject;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.managers.BuildUpManagerMysteryBuilding;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.managers.EstablishedManagerMysteryBuilding;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.managers.FinishAnimationManager;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.managers.IconStateMysteryBuildingManager;
   import net.bigpoint.cityrama.view.field.ui.components.interfaces.IBuildUpManagerImplementation;
   import net.bigpoint.cityrama.view.field.ui.components.interfaces.IFinishAnimationManager;
   import net.bigpoint.cityrama.view.field.ui.components.interfaces.IFinishAnimationManagerImplementation;
   
   public class MysteryBuildingFieldObject extends BillboardObject implements IBuildUpManagerImplementation, ITimerInterest, IFinishAnimationManagerImplementation
   {
      private var _enableMouseOver:Boolean = true;
      
      private var _finishAnimationManager:IFinishAnimationManager;
      
      public function MysteryBuildingFieldObject(param1:BillboardAssetsReferenceHolder, param2:MysteryBuildingObjectVo)
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_)
         {
            super(param1,param2);
            if(_loc3_ && Boolean(this))
            {
            }
            §§goto(addr43);
         }
         this.prepareBuildUpManager();
         if(_loc4_ || Boolean(param2))
         {
            §§goto(addr43);
         }
         addr43:
         this.prepareFinishAnimationManager();
      }
      
      public function startUnwrap() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            this.mysteryBuildingObjectVo.unwrapProgressIsRunning = true;
            if(_loc2_)
            {
               invalidateEstablishedManager();
               if(_loc1_ && Boolean(this))
               {
               }
            }
            this.invalidateFinishAnimationManager();
         }
      }
      
      public function invalidateFinishAnimationManager() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            this._finishAnimationManager.invalidateFinishAnimationManager();
         }
      }
      
      private function onUnwrapProgressDone(param1:ManagerEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc3_))
         {
            this.mysteryBuildingObjectVo.unwrapProgressIsRunning = false;
            if(!_loc3_)
            {
               dispatchEvent(new BuildingObjectEvent(BuildingObjectEvent.MYSTERY_UNWRAP_PROGRESS_CHANGED,this));
            }
         }
      }
      
      public function tick(param1:Number) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this.billboardObjectVo.currentTimeStamp = param1;
            if(!_loc2_)
            {
               if(billboardObjectVo.currentMode != "")
               {
                  if(_loc3_ || _loc3_)
                  {
                     if(this.mysteryBuildingObjectVo.percentageOfRemainingTimer)
                     {
                        if(_loc2_)
                        {
                        }
                     }
                  }
                  invalidateIconStateManager();
               }
            }
         }
      }
      
      override public function prepareIconStateManager() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            if(_iconStateManager == null)
            {
               if(_loc1_)
               {
                  _iconStateManager = new IconStateMysteryBuildingManager();
                  if(_loc2_)
                  {
                  }
                  §§goto(addr31);
               }
            }
         }
         _iconStateManager.prepareIconStateManager(billboardObjectVo,_iconContainer,_billbordObjectContainer);
         addr31:
      }
      
      override public function prepareEstablishedManager() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && Boolean(this)))
         {
            if(_establishedManager == null)
            {
               if(_loc2_)
               {
               }
            }
            §§goto(addr78);
         }
         if(_hitzoneAssistant == null)
         {
            if(_loc1_)
            {
               throw new RamaCityError("Please instantiate _hitzoneAssistant first");
            }
            addr65:
            _establishedManager = new EstablishedManagerMysteryBuilding();
            if(_loc1_)
            {
               _establishedManager.prepare(this.mysteryBuildingObjectVo,_billbordObjectContainer,_assetCollection.mainAsset);
            }
         }
         else
         {
            addContainer(_billbordObjectContainer);
            if(!(_loc2_ && Boolean(this)))
            {
               §§goto(addr65);
            }
         }
         addr78:
      }
      
      public function prepareBuildUpManager() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            if(_buildUpManager == null)
            {
               if(!_loc1_)
               {
                  _buildUpManager = new BuildUpManagerMysteryBuilding();
                  if(_loc1_ && Boolean(this))
                  {
                  }
               }
            }
            §§goto(addr47);
         }
         _buildUpManager.prepare(billboardObjectVo,super._billbordObjectContainer,super._assetCollection.mainAsset);
         addr47:
      }
      
      public function prepareFinishAnimationManager() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            §§push(this._finishAnimationManager);
            if(!(_loc2_ && _loc2_))
            {
               if(§§pop() == null)
               {
                  if(_loc1_)
                  {
                     this._finishAnimationManager = new FinishAnimationManager();
                     if(_loc1_ || Boolean(this))
                     {
                     }
                     addr70:
                     super._billbordObjectContainer.addEventListener(ManagerEvent.FINISH_ANIMATION,this.onUnwrapProgressDone);
                  }
                  §§push(this._finishAnimationManager);
               }
            }
            §§pop().prepareFinishAnimationManager(this.mysteryBuildingObjectVo,super._billbordObjectContainer,_productionAnimationContainer,_assetCollection.mainAsset);
            if(_loc1_)
            {
               §§goto(addr70);
            }
         }
      }
      
      public function invalidateBuildUpManager() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            _buildUpManager.invalidate();
            if(_loc1_)
            {
               if(_basementViewManager != null)
               {
                  if(_loc1_)
                  {
                  }
               }
            }
            invalidateBasementViewManager(true);
         }
      }
      
      override public function dispatchRollOver(param1:Boolean = false) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            if(this._enableMouseOver)
            {
               if(_loc3_ || _loc3_)
               {
                  super.dispatchRollOver(param1);
               }
            }
         }
      }
      
      override public function dispatchRollOut(param1:Boolean = false) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc2_))
         {
            if(this._enableMouseOver)
            {
               if(_loc3_ || param1)
               {
               }
            }
            §§goto(addr41);
         }
         super.dispatchRollOut(param1);
         addr41:
      }
      
      public function get mysteryBuildingObjectVo() : MysteryBuildingObjectVo
      {
         return billboardObjectVo as MysteryBuildingObjectVo;
      }
   }
}

