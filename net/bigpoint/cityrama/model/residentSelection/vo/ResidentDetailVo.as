package net.bigpoint.cityrama.model.residentSelection.vo
{
   import net.bigpoint.cityrama.constants.ServerResConst;
   import net.bigpoint.cityrama.view.common.components.vo.BriskDynaVo;
   import net.bigpoint.util.LocaUtils;
   
   public class ResidentDetailVo extends ResidentVo
   {
      private var _movePossible:Boolean;
      
      private var _locked:Boolean;
      
      public function ResidentDetailVo(param1:ResidentVo)
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            super(param1.type,param1.buildingLevel,param1.minUserLevel);
         }
      }
      
      public function set movePossible(param1:Boolean) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(this)))
         {
            this._movePossible = param1;
         }
      }
      
      public function set locked(param1:Boolean) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && param1))
         {
            this._locked = param1;
         }
      }
      
      public function get locked() : Boolean
      {
         return this._locked;
      }
      
      public function get movePossible() : Boolean
      {
         return this._movePossible;
      }
      
      public function get buttonText() : String
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            §§push(type == ServerResConst.RESOURCE_ACADEMICS);
            if(!(_loc1_ && Boolean(this)))
            {
               §§push(§§pop());
               if(_loc2_ || Boolean(this))
               {
                  if(!§§pop())
                  {
                     if(!_loc1_)
                     {
                        §§pop();
                        if(!(_loc1_ && Boolean(this)))
                        {
                           §§push(type == ServerResConst.RESOURCE_RICHMEN);
                           if(_loc2_ || _loc2_)
                           {
                           }
                        }
                     }
                  }
                  §§push(§§pop());
               }
               if(!§§pop())
               {
                  if(!_loc1_)
                  {
                     §§pop();
                     if(_loc1_)
                     {
                     }
                     addr85:
                     §§push(LocaUtils.getString("rcl.booklayer.residentSelection","rcl.booklayer.residentSelection.button.active"));
                     if(_loc2_)
                     {
                        return §§pop();
                     }
                     §§goto(addr96);
                  }
               }
            }
            addr82:
            if(§§pop())
            {
               if(_loc2_)
               {
                  §§goto(addr85);
               }
               §§goto(addr96);
            }
            addr96:
            return §§pop();
            §§push(LocaUtils.getString("rcl.booklayer.residentSelection","rcl.booklayer.residentSelection.button.inactive"));
         }
         §§goto(addr82);
         §§push(type == ServerResConst.RESOURCE_WORKERS);
      }
      
      public function get residentName() : String
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:String = type;
         if(!_loc2_)
         {
            §§push(ServerResConst.RESOURCE_RICHMEN);
            if(_loc3_ || _loc2_)
            {
               if(§§pop() === _loc1_)
               {
                  if(_loc3_)
                  {
                     §§push(0);
                     if(_loc2_)
                     {
                        addr134:
                     }
                  }
               }
               else
               {
                  §§push(ServerResConst.RESOURCE_ACADEMICS);
                  if(_loc3_)
                  {
                  }
                  addr129:
                  if(§§pop() !== _loc1_)
                  {
                     §§push(3);
                  }
               }
               §§goto(addr139);
               if(!_loc2_)
               {
                  §§goto(addr134);
               }
               §§goto(addr139);
            }
            if(§§pop() === _loc1_)
            {
               if(_loc3_ || _loc2_)
               {
               }
               §§goto(addr139);
            }
            else
            {
               §§goto(addr129);
               §§push(ServerResConst.RESOURCE_WORKERS);
            }
            §§goto(addr131);
         }
         §§push(1);
         if(_loc2_ && _loc2_)
         {
            §§goto(addr134);
         }
         addr139:
         switch(§§pop())
         {
            case 0:
               §§push(LocaUtils.getString("rcl.booklayer.residentSelection","rcl.booklayer.residentSelection.name.richMan"));
               if(_loc3_ || _loc3_)
               {
                  return §§pop();
               }
               break;
            case 1:
               §§push(LocaUtils.getString("rcl.booklayer.residentSelection","rcl.booklayer.residentSelection.name.academics"));
               if(!(_loc2_ && _loc3_))
               {
                  break;
               }
               §§goto(addr60);
               break;
            case 2:
               addr60:
               return §§pop();
               return LocaUtils.getString("rcl.booklayer.residentSelection","rcl.booklayer.residentSelection.name.worker");
            default:
               return "";
         }
         return §§pop();
      }
      
      public function get residentInfoText() : String
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:String = type;
         if(!(_loc2_ && _loc2_))
         {
            §§push(ServerResConst.RESOURCE_RICHMEN);
            if(_loc3_)
            {
               if(§§pop() === _loc1_)
               {
                  if(_loc3_ || Boolean(_loc1_))
                  {
                     §§push(0);
                     if(_loc3_ || Boolean(this))
                     {
                     }
                  }
                  else
                  {
                     addr117:
                     §§push(1);
                     if(_loc2_ && _loc3_)
                     {
                        addr145:
                     }
                  }
               }
               else
               {
                  §§push(ServerResConst.RESOURCE_ACADEMICS);
                  if(_loc2_ && Boolean(_loc1_))
                  {
                  }
                  addr135:
                  if(§§pop() !== _loc1_)
                  {
                     §§push(3);
                  }
               }
               §§goto(addr150);
            }
            if(§§pop() === _loc1_)
            {
               if(!_loc2_)
               {
                  §§goto(addr117);
               }
               §§goto(addr150);
            }
            else
            {
               §§goto(addr135);
               §§push(ServerResConst.RESOURCE_WORKERS);
            }
         }
         §§push(2);
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            §§goto(addr145);
         }
         addr150:
         switch(§§pop())
         {
            case 0:
               §§push(LocaUtils.getString("rcl.booklayer.residentSelection","rcl.booklayer.residentSelection.flavour.richMan"));
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  return §§pop();
               }
               §§goto(addr42);
               break;
            case 1:
               §§push(LocaUtils.getString("rcl.booklayer.residentSelection","rcl.booklayer.residentSelection.flavour.academics"));
               if(_loc3_ || Boolean(_loc1_))
               {
                  addr42:
                  return §§pop();
               }
               §§goto(addr57);
               break;
            case 2:
               §§push(LocaUtils.getString("rcl.booklayer.residentSelection","rcl.booklayer.residentSelection.flavour.worker"));
               if(!_loc2_)
               {
                  addr57:
                  return §§pop();
               }
               break;
            default:
               return LocaUtils.getString("rcl.booklayer.residentSelection","rcl.booklayer.residentSelection.flavour.unknown");
         }
         return §§pop();
      }
      
      public function get currencyName() : String
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:String = type;
         if(_loc2_)
         {
            §§push(ServerResConst.RESOURCE_RICHMEN);
            if(_loc2_)
            {
               if(§§pop() === _loc1_)
               {
                  if(_loc2_)
                  {
                     §§push(0);
                     if(_loc3_)
                     {
                        addr108:
                     }
                  }
                  §§goto(addr113);
               }
               else
               {
                  §§push(ServerResConst.RESOURCE_ACADEMICS);
                  if(_loc2_)
                  {
                     if(§§pop() === _loc1_)
                     {
                        if(_loc2_)
                        {
                        }
                        §§goto(addr113);
                     }
                     else
                     {
                        §§push(ServerResConst.RESOURCE_WORKERS);
                     }
                  }
               }
               §§goto(addr105);
            }
            if(§§pop() === _loc1_)
            {
               addr105:
               §§push(2);
               if(_loc2_)
               {
                  §§goto(addr108);
               }
               §§goto(addr113);
            }
            else
            {
               §§push(3);
            }
            §§goto(addr113);
         }
         §§push(1);
         if(_loc2_ || _loc3_)
         {
         }
         addr113:
         switch(§§pop())
         {
            case 0:
               §§push(LocaUtils.getString("rcl.misc.resources","rcl.misc.resources.virtualcurrency"));
               if(_loc2_)
               {
                  return §§pop();
               }
               break;
            case 1:
               §§push(LocaUtils.getString("rcl.misc.resources","rcl.misc.resources.educationpoints"));
               if(!_loc3_)
               {
                  return §§pop();
               }
               break;
            case 2:
               return LocaUtils.getString("rcl.misc.resources","rcl.misc.resources.productionpoints");
            default:
               return "";
         }
         return §§pop();
      }
      
      public function get cardBGImage() : BriskDynaVo
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:String = type;
         if(!_loc2_)
         {
            §§push(ServerResConst.RESOURCE_RICHMEN);
            if(!_loc2_)
            {
               if(§§pop() === _loc1_)
               {
                  if(_loc3_)
                  {
                     §§push(0);
                     if(_loc2_ && Boolean(this))
                     {
                     }
                  }
                  addr109:
               }
               else
               {
                  §§push(ServerResConst.RESOURCE_ACADEMICS);
                  if(_loc3_ || _loc3_)
                  {
                     if(§§pop() === _loc1_)
                     {
                        if(_loc2_)
                        {
                        }
                     }
                     else
                     {
                        §§push(ServerResConst.RESOURCE_WORKERS);
                     }
                     addr106:
                     §§push(2);
                     if(!_loc2_)
                     {
                        §§goto(addr109);
                     }
                  }
               }
               addr114:
               switch(§§pop())
               {
                  case 0:
                     return new BriskDynaVo("gui_popups_resSelectionPopup","card_bg_rich");
                  case 1:
                     return new BriskDynaVo("gui_popups_resSelectionPopup","card_bg_student");
                  case 2:
                     return new BriskDynaVo("gui_popups_resSelectionPopup","card_bg_work");
                  default:
                     return new BriskDynaVo("gui_popups_resSelectionPopup","card_bg_secret");
               }
            }
            if(§§pop() === _loc1_)
            {
               §§goto(addr106);
            }
            else
            {
               §§push(3);
            }
            §§goto(addr114);
         }
         §§push(1);
         if(_loc2_)
         {
            §§goto(addr109);
         }
         §§goto(addr114);
      }
      
      public function get currencyImage() : BriskDynaVo
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:String = type;
         if(!_loc2_)
         {
            §§push(ServerResConst.RESOURCE_RICHMEN);
            if(_loc3_ || _loc3_)
            {
               if(§§pop() === _loc1_)
               {
                  if(!_loc2_)
                  {
                     §§push(0);
                     if(!_loc3_)
                     {
                        addr105:
                     }
                  }
                  addr110:
                  switch(§§pop())
                  {
                     case 0:
                        return new BriskDynaVo("gui_resources_icons","layer_cc_icon");
                     case 1:
                        return new BriskDynaVo("gui_popups_resSelectionPopup","icon_educationpoints");
                     case 2:
                        return new BriskDynaVo("gui_popups_resSelectionPopup","icon_productionpoint");
                     default:
                        return null;
                  }
               }
               else
               {
                  §§push(ServerResConst.RESOURCE_ACADEMICS);
                  if(_loc2_)
                  {
                  }
                  addr100:
                  if(§§pop() !== _loc1_)
                  {
                     §§push(3);
                  }
                  §§goto(addr110);
               }
            }
            if(§§pop() === _loc1_)
            {
               if(!_loc2_)
               {
                  §§push(1);
                  if(_loc3_ || Boolean(_loc1_))
                  {
                  }
               }
               §§goto(addr110);
            }
            else
            {
               §§goto(addr100);
               §§push(ServerResConst.RESOURCE_WORKERS);
            }
         }
         §§push(2);
         if(_loc3_)
         {
            §§goto(addr105);
         }
         §§goto(addr110);
      }
   }
}

