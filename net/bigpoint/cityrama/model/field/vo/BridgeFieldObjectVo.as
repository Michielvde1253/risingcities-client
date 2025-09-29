package net.bigpoint.cityrama.model.field.vo
{
   import net.bigpoint.cityrama.model.horizon.vo.HorizionSettingsVo;
   import net.bigpoint.cityrama.view.field.ui.components.interfaces.IIcondataVo;
   
   public class BridgeFieldObjectVo extends PlayfieldSwitchFieldObjectVo implements IIcondataVo
   {
      public function BridgeFieldObjectVo()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super();
         }
      }
      
      override public function get assetFrame() : String
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:String = state;
         if(!_loc3_)
         {
            if(PlayfieldSwitchFieldObjectVo.STATE_IN_PROGRESS === _loc1_)
            {
               if(_loc2_)
               {
                  §§push(0);
                  if(_loc3_ && _loc2_)
                  {
                  }
               }
               else
               {
                  addr122:
                  §§push(1);
                  if(_loc2_)
                  {
                  }
               }
               addr136:
            }
            else if(PlayfieldSwitchFieldObjectVo.STATE_BLOCKED === _loc1_)
            {
               if(_loc2_)
               {
                  §§goto(addr122);
               }
            }
            else if(PlayfieldSwitchFieldObjectVo.STATE_DONE !== _loc1_)
            {
               §§push(2);
            }
            §§goto(addr138);
         }
         §§push(3);
         if(!_loc3_)
         {
            §§goto(addr136);
         }
         addr138:
         switch(§§pop())
         {
            case 0:
               §§push("wip_");
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  §§push(HorizionSettingsVo.playfieldIdToGfxId(currentPlayfieldId));
                  if(_loc2_ || Boolean(this))
                  {
                     §§push(§§pop() + §§pop());
                     if(_loc2_ || Boolean(this))
                     {
                        return §§pop();
                     }
                  }
                  else
                  {
                     addr70:
                     §§push(§§pop() + §§pop());
                     if(_loc3_)
                     {
                        break;
                     }
                  }
                  return §§pop();
               }
               break;
            case 1:
               §§push("damaged_");
               if(_loc2_ || _loc2_)
               {
                  §§push(HorizionSettingsVo.playfieldIdToGfxId(currentPlayfieldId));
                  if(!_loc2_)
                  {
                     addr88:
                     §§push(§§pop() + §§pop());
                     break;
                  }
                  §§goto(addr70);
               }
               break;
            default:
               §§push("repaired_");
               if(_loc2_ || _loc3_)
               {
                  §§goto(addr88);
                  return HorizionSettingsVo.playfieldIdToGfxId(currentPlayfieldId);
               }
         }
         return §§pop();
      }
   }
}

