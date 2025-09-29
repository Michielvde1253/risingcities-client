package net.bigpoint.cityrama.view.residentSelection.ui.components
{
   import flash.events.MouseEvent;
   import net.bigpoint.cityrama.constants.ServerResConst;
   import net.bigpoint.cityrama.model.residentSelection.ResidentSelectionEvent;
   import net.bigpoint.cityrama.model.residentSelection.vo.ResidentDetailVo;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.DynamicImageButton;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.MultistateButton;
   import net.bigpoint.cityrama.view.residentSelection.ui.skins.ResidentChoiceActiveSkin;
   import net.bigpoint.cityrama.view.residentSelection.ui.skins.ResidentChoiceInactiveSkin;
   import net.bigpoint.cityrama.view.residentSelection.ui.skins.ResidentChoiceUnknownSkin;
   import net.bigpoint.util.LocaUtils;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.HGroup;
   import spark.components.supportClasses.SkinnableComponent;
   
   public class ResidentChoiceDetailComponent extends SkinnableComponent
   {
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_ || _loc2_)
      {
         _skinParts = {
            "infoText":false,
            "levelFeatureButton":false,
            "background":true,
            "actionButton":true,
            "residentType":true,
            "levelAmount":false,
            "currencyIcon":false,
            "needIcon":false,
            "needFeatureButton":false,
            "levelIcon":false,
            "levelGroup":false
         };
      }
      
      public var background:BriskImageDynaLib;
      
      public var residentType:LocaLabel;
      
      public var actionButton:MultistateButton;
      
      public var currencyIcon:BriskImageDynaLib;
      
      public var levelAmount:LocaLabel;
      
      public var infoText:LocaLabel;
      
      public var levelFeatureButton:DynamicImageButton;
      
      public var needFeatureButton:DynamicImageButton;
      
      public var needIcon:BriskImageDynaLib;
      
      public var levelIcon:BriskImageDynaLib;
      
      public var levelGroup:HGroup;
      
      private var _data:ResidentDetailVo;
      
      private var _isDirty:Boolean;
      
      public function ResidentChoiceDetailComponent()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || Boolean(this))
         {
            super();
         }
      }
      
      public function set data(param1:ResidentDetailVo) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(this))
         {
            §§push(RandomUtilities.isEqual(param1,this._data));
            if(_loc2_ || _loc3_)
            {
               if(!§§pop())
               {
                  addr125:
                  if(_loc2_)
                  {
                     this._data = param1;
                     if(_loc2_ || Boolean(param1))
                     {
                        this._isDirty = true;
                        if(_loc2_ || Boolean(param1))
                        {
                        }
                     }
                     §§push(this._data);
                     if(_loc2_ || Boolean(param1))
                     {
                        §§push(§§pop().locked);
                        if(_loc3_ && Boolean(param1))
                        {
                        }
                        addr104:
                        if(§§pop())
                        {
                           if(!(_loc3_ && _loc3_))
                           {
                              setStyle("skinClass",ResidentChoiceActiveSkin);
                              if(_loc3_)
                              {
                              }
                           }
                        }
                        else
                        {
                           setStyle("skinClass",ResidentChoiceInactiveSkin);
                           if(_loc2_)
                           {
                           }
                        }
                     }
                     addr96:
                     §§goto(addr104);
                     §§push(§§pop().movePossible);
                  }
                  invalidateProperties();
               }
            }
            if(§§pop())
            {
               if(!_loc3_)
               {
                  setStyle("skinClass",ResidentChoiceUnknownSkin);
                  if(!(_loc3_ && _loc3_))
                  {
                     §§goto(addr125);
                  }
               }
            }
            else
            {
               §§goto(addr96);
               §§push(this._data);
            }
         }
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            super.commitProperties();
            addr229:
            if(_loc1_)
            {
               §§push(this._data);
               if(!(_loc2_ && _loc2_))
               {
                  §§push(§§pop());
                  if(!(_loc2_ && _loc1_))
                  {
                     if(§§pop())
                     {
                        if(!_loc2_)
                        {
                           §§pop();
                           if(!(_loc2_ && _loc1_))
                           {
                              §§push(this._isDirty);
                              if(!(_loc2_ && _loc1_))
                              {
                                 §§push(§§pop());
                                 if(_loc1_)
                                 {
                                 }
                              }
                           }
                        }
                        §§goto(addr232);
                     }
                     if(§§pop())
                     {
                        if(_loc1_)
                        {
                           this._isDirty = false;
                           if(_loc1_ || Boolean(this))
                           {
                              §§push(this.actionButton);
                              if(_loc1_)
                              {
                                 §§pop().label = this._data.buttonText;
                                 if(_loc1_ || _loc1_)
                                 {
                                    §§push(this.background);
                                    if(_loc1_)
                                    {
                                       addr121:
                                       §§push(this._data);
                                       if(_loc1_ || Boolean(this))
                                       {
                                          §§push(§§pop().cardBGImage);
                                          if(_loc1_)
                                          {
                                             addr123:
                                             §§push(§§pop().dynaLibName);
                                             if(!_loc2_)
                                             {
                                                §§pop().dynaLibName = §§pop();
                                                if(!_loc2_)
                                                {
                                                   §§push(this.background);
                                                }
                                             }
                                             §§pop().dynaBmpSourceName = §§pop();
                                             if(_loc2_ && _loc1_)
                                             {
                                             }
                                             this.infoText.text = this._data.residentInfoText;
                                             if(!_loc2_)
                                             {
                                                §§push(this._data);
                                                if(_loc1_)
                                                {
                                                   §§push(§§pop().locked);
                                                   if(_loc1_ || _loc2_)
                                                   {
                                                   }
                                                   addr232:
                                                   if(§§pop())
                                                   {
                                                      if(_loc1_)
                                                      {
                                                         addr237:
                                                         this.actionButton.addEventListener(MouseEvent.CLICK,this.onActionButtonClicked);
                                                         if(_loc2_)
                                                         {
                                                         }
                                                      }
                                                      §§goto(addr246);
                                                   }
                                                   this.setTooltips();
                                                   §§goto(addr246);
                                                }
                                             }
                                          }
                                          addr122:
                                          §§goto(addr123);
                                          §§push(§§pop().dynaBmpName);
                                       }
                                       §§goto(addr122);
                                       §§push(§§pop().cardBGImage);
                                    }
                                    §§goto(addr121);
                                    §§push(this._data);
                                 }
                                 this.residentType.text = this._data.residentName;
                                 if(!_loc2_)
                                 {
                                    §§goto(addr123);
                                 }
                              }
                              §§goto(addr237);
                           }
                           addr162:
                           this.levelAmount.text = String(this._data.buildingLevel);
                           if(_loc1_ || _loc1_)
                           {
                           }
                        }
                        §§push(this.currencyIcon);
                        if(!(_loc2_ && _loc1_))
                        {
                           addr208:
                           §§push(this._data);
                           if(!_loc2_)
                           {
                              §§push(§§pop().currencyImage);
                              if(!_loc2_)
                              {
                                 addr210:
                                 §§push(§§pop().dynaBmpName);
                                 if(!(_loc2_ && _loc1_))
                                 {
                                    §§pop().dynaBmpSourceName = §§pop();
                                    if(_loc1_)
                                    {
                                       addr204:
                                       §§push(this.currencyIcon);
                                    }
                                 }
                                 §§pop().dynaLibName = §§pop();
                                 if(_loc1_)
                                 {
                                 }
                                 §§goto(addr237);
                              }
                              addr209:
                              §§goto(addr210);
                              §§push(§§pop().dynaLibName);
                           }
                           §§goto(addr209);
                           §§push(§§pop().currencyImage);
                        }
                        §§goto(addr208);
                        §§push(this._data);
                     }
                     addr246:
                     return;
                  }
                  if(!§§pop())
                  {
                     if(_loc1_)
                     {
                        §§goto(addr162);
                     }
                     §§goto(addr204);
                  }
                  §§goto(addr232);
               }
               addr231:
               §§goto(addr232);
               §§push(§§pop().movePossible);
            }
            §§goto(addr231);
            §§push(this._data);
         }
         this.needFeatureButton.addEventListener(MouseEvent.CLICK,this.onNeedFeatureInfoClick);
         if(!_loc2_)
         {
            §§goto(addr229);
         }
         §§goto(addr237);
      }
      
      private function setTooltips() : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc1_:* = null;
         if(!(_loc4_ && _loc3_))
         {
            if(!this._data.locked)
            {
               if(!(_loc4_ && _loc3_))
               {
                  this.needFeatureButton.toolTip = LocaUtils.getString("rcl.tooltips.residentSelection","rcl.tooltips.residentSelection.feature.needs");
                  if(_loc3_)
                  {
                     this.levelFeatureButton.toolTip = LocaUtils.getString("rcl.tooltips.residentSelection","rcl.tooltips.residentSelection.feature.upgrade");
                     if(!_loc4_)
                     {
                        this.needIcon.toolTip = LocaUtils.getString("rcl.tooltips.residentSelection","rcl.tooltips.residentSelection.needs");
                        if(_loc3_ || _loc3_)
                        {
                           this.currencyIcon.toolTip = LocaUtils.getString("rcl.tooltips.residentSelection","rcl.tooltips.residentSelection.currency",[this._data.currencyName]);
                           if(_loc4_ && Boolean(this))
                           {
                           }
                        }
                     }
                     var _loc2_:* = this._data.type;
                     if(_loc3_)
                     {
                        §§push(ServerResConst.RESOURCE_WORKERS);
                        if(_loc3_ || _loc3_)
                        {
                           if(§§pop() === _loc2_)
                           {
                              if(!_loc4_)
                              {
                                 §§push(0);
                                 if(_loc4_)
                                 {
                                 }
                              }
                           }
                           else
                           {
                              §§push(ServerResConst.RESOURCE_RICHMEN);
                              if(_loc3_ || Boolean(_loc2_))
                              {
                                 if(§§pop() === _loc2_)
                                 {
                                    if(_loc3_ || Boolean(this))
                                    {
                                    }
                                 }
                                 else
                                 {
                                    §§push(ServerResConst.RESOURCE_ACADEMICS);
                                 }
                                 addr244:
                                 §§push(2);
                                 if(_loc3_)
                                 {
                                    addr247:
                                 }
                              }
                           }
                           addr252:
                           switch(§§pop())
                           {
                              case 0:
                                 §§push(LocaUtils.getString("rcl.misc.resources","rcl.misc.resources.population.worker"));
                                 if(_loc3_ || Boolean(_loc2_))
                                 {
                                    §§push(§§pop());
                                    if(!_loc4_)
                                    {
                                       _loc1_ = §§pop();
                                       if(!(_loc3_ || Boolean(this)))
                                       {
                                          addr168:
                                       }
                                    }
                                    else
                                    {
                                       addr152:
                                       §§push(§§pop());
                                       if(!(_loc3_ || Boolean(this)))
                                       {
                                          addr182:
                                          _loc1_ = §§pop();
                                          addr181:
                                          if(_loc3_)
                                          {
                                          }
                                          break;
                                       }
                                    }
                                    addr261:
                                    this.background.toolTip = _loc1_;
                                    break;
                                 }
                                 addr160:
                                 _loc1_ = §§pop();
                                 if(_loc3_ || Boolean(_loc1_))
                                 {
                                    §§goto(addr168);
                                 }
                                 §§goto(addr261);
                              case 1:
                                 §§push(LocaUtils.getString("rcl.misc.resources","rcl.misc.resources.population.richmen"));
                                 if(!(_loc4_ && Boolean(_loc1_)))
                                 {
                                    §§goto(addr152);
                                 }
                                 §§goto(addr160);
                              case 2:
                                 §§push(LocaUtils.getString("rcl.misc.resources","rcl.misc.resources.population.academics"));
                                 if(!(_loc4_ && Boolean(this)))
                                 {
                                    §§goto(addr181);
                                 }
                                 §§goto(addr182);
                              default:
                                 §§goto(addr261);
                           }
                        }
                        if(§§pop() === _loc2_)
                        {
                           §§goto(addr244);
                        }
                        else
                        {
                           §§push(3);
                        }
                        §§goto(addr252);
                     }
                     addr108:
                     §§push(1);
                     if(!_loc3_)
                     {
                        §§goto(addr247);
                     }
                     §§goto(addr252);
                     addr108:
                  }
               }
               this.levelIcon.toolTip = LocaUtils.getString("rcl.tooltips.residentSelection","rcl.tooltips.residentSelection.unlock",[this._data.buildingLevel]);
               if(_loc4_ && Boolean(_loc1_))
               {
               }
               §§goto(addr108);
            }
            return;
         }
         this.levelGroup.toolTip = this.levelIcon.toolTip;
         §§goto(addr108);
      }
      
      private function onLevelFeatureClick(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(param1)))
         {
            dispatchEvent(new ResidentSelectionEvent(ResidentSelectionEvent.OPEN_FEATURE_UPGRADE,true,true));
         }
      }
      
      private function onNeedFeatureInfoClick(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(param1))
         {
            dispatchEvent(new ResidentSelectionEvent(ResidentSelectionEvent.OPEN_FEATURE_NEEDS,true,true));
         }
      }
      
      private function onActionButtonClicked(param1:MouseEvent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_ || _loc2_)
         {
            this.actionButton.enabled = false;
         }
         var _loc2_:ResidentSelectionEvent = new ResidentSelectionEvent(ResidentSelectionEvent.RESIDENT_SELECTED,true,true);
         if(!(_loc4_ && _loc3_))
         {
            _loc2_.residentType = this._data.type;
            if(_loc3_ || Boolean(_loc2_))
            {
            }
            §§goto(addr68);
         }
         dispatchEvent(_loc2_);
         addr68:
      }
   }
}

