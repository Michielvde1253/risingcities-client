package net.bigpoint.cityrama.view.field.ui.components.fieldObjects.managers
{
   import net.bigpoint.cityrama.model.field.interfaces.IEmergencyInfrastructureVO;
   
   public class InfrastructureBasementViewManager extends BasementViewManager
   {
      public function InfrastructureBasementViewManager()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super();
         }
      }
      
      override protected function get targetFrame() : String
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:IEmergencyInfrastructureVO = _billboardObjVo as IEmergencyInfrastructureVO;
         §§push(_loc1_.department[0] + "_");
         if(!_loc3_)
         {
            §§push(§§pop() + _billboardObjVo.configPlayfieldItemVo.sizeX);
            if(_loc3_ && Boolean(_loc1_))
            {
            }
            addr52:
            return §§pop() + _billboardObjVo.configPlayfieldItemVo.sizeY;
            addr48:
         }
         §§push(§§pop() + "_");
         if(!_loc3_)
         {
            §§goto(addr48);
         }
         §§goto(addr52);
      }
   }
}

