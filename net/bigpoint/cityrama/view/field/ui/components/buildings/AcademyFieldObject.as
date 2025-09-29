package net.bigpoint.cityrama.view.field.ui.components.buildings
{
   import net.bigpoint.cityrama.model.field.interfaces.ITimerInterest;
   import net.bigpoint.cityrama.model.field.vo.AcademyFieldObjectVo;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.BillboardAssetsReferenceHolder;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.managers.BuildUpManagerDefault;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.managers.IconStateAcademyManager;
   import net.bigpoint.cityrama.view.field.ui.components.interfaces.IBuildUpManagerImplementation;
   
   public class AcademyFieldObject extends SpecialFieldObject implements IBuildUpManagerImplementation, ITimerInterest
   {
      public function AcademyFieldObject(param1:BillboardAssetsReferenceHolder, param2:AcademyFieldObjectVo)
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!(_loc4_ && Boolean(param1)))
         {
            super(param1,param2);
            if(_loc3_)
            {
               this.prepareBuildUpManager();
            }
         }
      }
      
      override public function prepareIconStateManager() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            if(_iconStateManager == null)
            {
               if(_loc2_ || _loc2_)
               {
               }
            }
            §§goto(addr44);
         }
         _iconStateManager = new IconStateAcademyManager();
         if(!(_loc1_ && _loc2_))
         {
            §§goto(addr44);
         }
         addr44:
         _iconStateManager.prepareIconStateManager(billboardObjectVo,_iconContainer,_billbordObjectContainer);
      }
      
      override public function invalidateIconStateManager(param1:Boolean = false) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            _iconStateManager.invalidateIconStateManager(param1);
         }
      }
      
      public function prepareBuildUpManager() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            if(_buildUpManager == null)
            {
               if(_loc2_)
               {
               }
            }
            §§goto(addr42);
         }
         _buildUpManager = new BuildUpManagerDefault();
         if(!_loc1_)
         {
            _buildUpManager.prepare(billboardObjectVo,super._billbordObjectContainer,super._assetCollection.buildUpAssets);
         }
         addr42:
      }
      
      public function invalidateBuildUpManager() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            _buildUpManager.invalidate();
            if(_loc1_ || _loc2_)
            {
            }
            §§goto(addr44);
         }
         if(_basementViewManager != null)
         {
            if(_loc1_ || _loc2_)
            {
               invalidateBasementViewManager(true);
            }
         }
         addr44:
      }
      
      public function get academyFieldObjectVo() : AcademyFieldObjectVo
      {
         return _data as AcademyFieldObjectVo;
      }
      
      override public function tick(param1:Number) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this.academyFieldObjectVo.currentTimeStamp = param1;
         }
      }
   }
}

