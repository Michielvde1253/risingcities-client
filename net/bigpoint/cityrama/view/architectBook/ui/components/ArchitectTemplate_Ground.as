package net.bigpoint.cityrama.view.architectBook.ui.components
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import mx.binding.BindingManager;
   import mx.core.DeferredInstanceFromFunction;
   import mx.core.IFlexModuleFactory;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import net.bigpoint.cityrama.model.architecturalBook.vo.BlueprintVo;
   import net.bigpoint.cityrama.model.architecturalBook.vo.CenterItemDataVo;
   import net.bigpoint.cityrama.model.architecturalBook.vo.VerifiedBlueprintVo;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.BuildingCostComponent;
   import net.bigpoint.cityrama.view.common.components.DynamicImageButton;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.MultistateButton;
   import net.bigpoint.cityrama.view.common.components.PostitHeaderComponent;
   import net.bigpoint.cityrama.view.common.components.StickyNoteComponent;
   import net.bigpoint.util.LocaUtils;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   
   public class ArchitectTemplate_Ground extends Group
   {
      public static const NAME:String = "ArchitectTemplate_Grounds";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!_loc1_)
      {
         NAME = "ArchitectTemplate_Grounds";
      }
      
      private var _597326554buildNowButton:MultistateButton;
      
      private var _1364013995center:DetailsCenterComponent;
      
      private var _1253508016costComponent:BuildingCostComponent;
      
      private var _1684755691flavorText:LocaLabel;
      
      private var _188635812restrictionFeatureButton:DynamicImageButton;
      
      private var _294445069restrictionGfx:BriskImageDynaLib;
      
      private var _505777645restrictionGroup:StickyNoteComponent;
      
      private var _1516951929restrictionHeader:PostitHeaderComponent;
      
      private var _538066039restrictionName:LocaLabel;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:BlueprintVo;
      
      private var _veryData:VerifiedBlueprintVo;
      
      public function ArchitectTemplate_Ground()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc1_)
         {
            super();
            if(!_loc1_)
            {
               mx_internal::_document = this;
               if(_loc2_)
               {
                  this.percentWidth = 100;
                  if(_loc2_ || _loc1_)
                  {
                     this.percentHeight = 100;
                     if(_loc2_ || Boolean(this))
                     {
                     }
                     addr86:
                     this.addEventListener("creationComplete",this.___ArchitectTemplate_Ground_Group1_creationComplete);
                  }
               }
            }
            this.mxmlContent = [this._ArchitectTemplate_Ground_HGroup1_c(),this._ArchitectTemplate_Ground_VGroup1_c(),this._ArchitectTemplate_Ground_VGroup2_c(),this._ArchitectTemplate_Ground_VGroup3_c()];
            if(!(_loc1_ && _loc1_))
            {
               §§goto(addr86);
            }
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            super.moduleFactory = param1;
            if(_loc2_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc3_ && _loc2_)
                  {
                  }
               }
               §§goto(addr43);
            }
            return;
         }
         this.__moduleFactoryInitialized = true;
         addr43:
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super.initialize();
         }
      }
      
      protected function handleCreationComplete(param1:FlexEvent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!_loc4_)
         {
            §§push(this.buildNowButton);
            if(_loc3_ || _loc2_)
            {
               §§pop().label = LocaUtils.getString("rcl.booklayer.architect","rcl.booklayer.architect.buildNow");
               if(_loc3_ || _loc3_)
               {
                  this.restrictionHeader.text = LocaUtils.getString("rcl.booklayer.architect","rcl.booklayer.architect.buildableLand");
                  §§goto(addr102);
               }
               §§goto(addr100);
            }
            §§pop().addEventListener(MouseEvent.CLICK,this.handleBuildClick);
            if(_loc4_)
            {
            }
            addr100:
            this.updateAll();
            §§goto(addr102);
         }
         var _loc2_:Boolean;
         this.restrictionFeatureButton.includeInLayout = _loc2_ = false;
         this.restrictionFeatureButton.visible = _loc2_;
         if(_loc3_ || _loc3_)
         {
            this.setupCenter();
            if(_loc4_ && _loc2_)
            {
            }
            addr102:
            if(!(_loc4_ && Boolean(this)))
            {
               §§push(this.buildNowButton);
            }
            return;
         }
         §§goto(addr100);
      }
      
      override public function get name() : String
      {
         return NAME;
      }
      
      private function handleEffectFeatureClick() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc2_))
         {
            dispatchEvent(new Event("effectFeatureClick"));
         }
      }
      
      private function handleBuildClick(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc2_))
         {
            dispatchEvent(new Event("buildNow"));
         }
      }
      
      private function handleRestrictionFeatureClick() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            dispatchEvent(new Event("restrictionFeatureClick"));
         }
      }
      
      public function setData(param1:VerifiedBlueprintVo) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc3_))
         {
            this._data = param1.bluePrintVO;
            if(_loc3_ || _loc3_)
            {
            }
            §§goto(addr49);
         }
         this._veryData = param1;
         if(!(_loc2_ && Boolean(param1)))
         {
            §§goto(addr49);
         }
         addr49:
         invalidateProperties();
      }
      
      private function updateAll() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc2_))
         {
            §§push(this.flavorText);
            §§push(LocaUtils);
            §§push("rcl.playfielditems.shortdescription");
            §§push("rcl.playfielditems.shortdescription.");
            if(!_loc2_)
            {
               §§push(§§pop() + this._data.configObj.localeId);
            }
            §§pop().text = §§pop().getString(§§pop(),§§pop());
            if(_loc1_)
            {
               §§push(this._veryData.buildableLandVO.visualName);
               if(_loc1_)
               {
                  if(§§pop() != "")
                  {
                     if(_loc1_)
                     {
                        §§push(this.restrictionGfx);
                        if(_loc1_)
                        {
                           §§push(this._veryData);
                           if(_loc1_ || Boolean(this))
                           {
                              §§push(§§pop().buildableLandVO);
                              if(_loc1_ || _loc2_)
                              {
                                 §§push(§§pop().visualLibName);
                                 if(!(_loc2_ && _loc2_))
                                 {
                                    §§pop().dynaLibName = §§pop();
                                    if(_loc1_ || Boolean(this))
                                    {
                                       §§push(this.restrictionGfx);
                                       if(_loc1_)
                                       {
                                          §§push(this._veryData);
                                          if(!(_loc2_ && _loc2_))
                                          {
                                             §§push(§§pop().buildableLandVO);
                                             if(_loc1_)
                                             {
                                             }
                                             addr121:
                                             §§pop().toolTip = §§pop().toolTip;
                                             addr160:
                                             if(_loc1_)
                                             {
                                                this.restrictionName.text = this._veryData.buildableLandVO.descriptionText;
                                                if(_loc1_)
                                                {
                                                }
                                                addr203:
                                                §§push(this._data.state);
                                             }
                                             §§push(this._data);
                                             if(!(_loc2_ && _loc1_))
                                             {
                                                §§push(§§pop().state);
                                                if(_loc1_ || _loc2_)
                                                {
                                                   §§push(BlueprintVo.STATE_FULLY_CONSTRUCTED_AVAILABLE);
                                                   if(!_loc2_)
                                                   {
                                                      §§push(§§pop() == §§pop());
                                                      if(_loc1_)
                                                      {
                                                         if(!§§pop())
                                                         {
                                                            if(!_loc2_)
                                                            {
                                                               §§pop();
                                                               if(_loc1_)
                                                               {
                                                                  §§goto(addr203);
                                                               }
                                                            }
                                                         }
                                                      }
                                                      addr209:
                                                      if(§§pop())
                                                      {
                                                         addr263:
                                                         if(!_loc2_)
                                                         {
                                                            §§push(this.costComponent);
                                                            if(!(_loc2_ && _loc2_))
                                                            {
                                                               §§push("noCosts");
                                                               if(_loc1_)
                                                               {
                                                                  §§pop().currentState = §§pop();
                                                                  if(!(_loc2_ && _loc1_))
                                                                  {
                                                                     addr232:
                                                                     §§push(this.costComponent);
                                                                     if(_loc1_)
                                                                     {
                                                                        §§pop().invalidateProperties();
                                                                        if(_loc1_)
                                                                        {
                                                                        }
                                                                     }
                                                                  }
                                                               }
                                                               addr252:
                                                               §§pop().currentState = §§pop();
                                                               if(_loc1_)
                                                               {
                                                               }
                                                            }
                                                            addr251:
                                                            §§goto(addr252);
                                                            §§push("hasCosts");
                                                         }
                                                         this.setTooltips();
                                                      }
                                                      else
                                                      {
                                                         §§push(this.costComponent);
                                                         if(_loc1_)
                                                         {
                                                            §§goto(addr251);
                                                         }
                                                      }
                                                      §§pop().setData(this._veryData.costVOList);
                                                      if(_loc1_)
                                                      {
                                                         §§goto(addr263);
                                                      }
                                                   }
                                                   addr208:
                                                   §§goto(addr209);
                                                   §§push(§§pop() == §§pop());
                                                }
                                             }
                                             §§goto(addr203);
                                             addr120:
                                          }
                                       }
                                    }
                                    addr140:
                                    §§push(this.restrictionGroup);
                                    if(!_loc2_)
                                    {
                                       §§push(true);
                                       if(!(_loc2_ && Boolean(this)))
                                       {
                                          §§pop().visible = §§pop();
                                          if(!(_loc2_ && _loc2_))
                                          {
                                             §§goto(addr160);
                                          }
                                          §§goto(addr232);
                                       }
                                    }
                                    §§pop().visible = §§pop();
                                    if(_loc1_ || _loc1_)
                                    {
                                       §§goto(addr160);
                                    }
                                 }
                                 addr107:
                                 §§pop().dynaBmpSourceName = §§pop();
                                 if(_loc1_ || _loc1_)
                                 {
                                    §§push(this.restrictionGfx);
                                 }
                                 §§goto(addr140);
                              }
                              §§push(§§pop().visualName);
                              if(_loc1_ || _loc1_)
                              {
                                 §§goto(addr107);
                              }
                              §§goto(addr121);
                           }
                           addr119:
                           §§goto(addr120);
                           §§push(§§pop().buildableLandVO);
                        }
                        §§goto(addr119);
                        §§push(this._veryData);
                     }
                     §§goto(addr263);
                  }
                  else
                  {
                     §§push(this.restrictionGroup);
                  }
                  §§goto(addr140);
                  §§push(false);
               }
               §§goto(addr208);
               §§push(BlueprintVo.STATE_BUY_MORE_WITH_RC);
            }
            §§goto(addr209);
            §§push(this.costComponent);
         }
      }
      
      public function setSubData(param1:VerifiedBlueprintVo) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(this))
         {
            this._veryData = param1;
            if(_loc3_ || _loc2_)
            {
               invalidateProperties();
            }
         }
      }
      
      public function get data() : BlueprintVo
      {
         return this._data;
      }
      
      private function setTooltips() : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         §§push(LocaUtils.getString("rcl.tooltips.architecturalBook","rcl.tooltips.architecturalBook.detail.arrowLeft"));
         if(_loc3_ || _loc3_)
         {
            §§push(§§pop());
         }
         var _loc1_:* = §§pop();
         §§push(LocaUtils.getString("rcl.tooltips.architecturalBook","rcl.tooltips.architecturalBook.detail.arrowRight"));
         if(!(_loc4_ && _loc1_))
         {
            §§push(§§pop());
         }
         var _loc2_:* = §§pop();
         if(!_loc4_)
         {
            §§push(this.center);
            if(_loc3_)
            {
               §§push("tooltipLeftScroll");
               if(!_loc4_)
               {
                  §§push(_loc1_);
                  if(!(_loc4_ && _loc2_))
                  {
                     §§pop().setStyle(§§pop(),§§pop());
                     addr137:
                     addr126:
                     addr128:
                     if(_loc3_)
                     {
                        §§push(this.center);
                     }
                     §§push(this._data.locked);
                     if(_loc3_ || _loc1_)
                     {
                        addr136:
                        §§push(!§§pop());
                     }
                     if(§§pop())
                     {
                        if(_loc4_)
                        {
                        }
                        §§goto(addr147);
                     }
                     this.restrictionFeatureButton.toolTip = LocaUtils.getString("rcl.tooltips.architecturalBook","rcl.tooltips.architecturalBook.detail.feature.restrictions");
                     §§goto(addr147);
                  }
                  addr70:
                  §§pop().setStyle(§§pop(),§§pop());
                  if(!_loc4_)
                  {
                     this.buildNowButton.toolTip = LocaUtils.getString("rcl.tooltips.architecturalBook","rcl.tooltips.architecturalBook.detail.placeButton");
                     if(_loc4_ && _loc1_)
                     {
                     }
                     addr147:
                     return;
                  }
               }
               addr62:
               §§goto(addr70);
               §§push(_loc2_);
            }
            §§goto(addr62);
            §§push("tooltipRightScroll");
         }
         §§push(this._data);
         if(_loc3_ || Boolean(this))
         {
            §§push(§§pop().permissionBuyable);
            if(!(_loc4_ && _loc2_))
            {
               §§push(§§pop());
               if(!(_loc4_ && _loc2_))
               {
                  if(§§pop())
                  {
                     if(_loc3_)
                     {
                     }
                  }
                  §§goto(addr137);
               }
               §§goto(addr136);
            }
            §§pop();
            if(_loc3_)
            {
               §§goto(addr126);
            }
            §§goto(addr137);
         }
         §§goto(addr128);
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc2_))
         {
            super.commitProperties();
            if(!_loc1_)
            {
               this.setupCenter();
               if(_loc2_ || Boolean(this))
               {
                  this.setTooltips();
                  if(_loc1_ && _loc2_)
                  {
                  }
               }
            }
            this.updateAll();
         }
      }
      
      private function setupCenter() : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         if(_loc5_)
         {
            §§push(this._data);
            if(!(_loc4_ && _loc2_))
            {
               §§push(§§pop().state);
               if(!_loc4_)
               {
                  addr369:
                  §§push(BlueprintVo.STATE_FULLY_CONSTRUCTED_AVAILABLE);
                  if(!_loc4_)
                  {
                     if(§§pop() == §§pop())
                     {
                        if(_loc5_ || _loc1_)
                        {
                           §§push(this.buildNowButton);
                           if(_loc5_ || Boolean(this))
                           {
                              §§push(true);
                              if(_loc5_ || _loc1_)
                              {
                                 §§pop().enabled = §§pop();
                                 if(!(_loc4_ && _loc3_))
                                 {
                                    §§push(this.buildNowButton);
                                    if(!_loc4_)
                                    {
                                       §§push(LocaUtils.getString("rcl.booklayer.architect","rcl.booklayer.architect.button.place.capital"));
                                       if(_loc5_ || Boolean(this))
                                       {
                                          §§pop().label = §§pop();
                                          if(!_loc4_)
                                          {
                                             §§push(this.buildNowButton);
                                             if(_loc5_)
                                             {
                                                §§push(LocaUtils.getString("rcl.booklayer.architect","rcl.booklayer.architect.button.place.tooltip"));
                                                if(_loc5_ || _loc2_)
                                                {
                                                }
                                                addr281:
                                                §§pop().imageNameLeft = §§pop();
                                                addr345:
                                                if(!(_loc4_ && _loc1_))
                                                {
                                                   addr289:
                                                   §§push(this._data);
                                                   if(_loc5_ || _loc2_)
                                                   {
                                                      §§push(§§pop().state);
                                                      if(_loc5_)
                                                      {
                                                      }
                                                      addr367:
                                                      §§push(BlueprintVo.STATE_DOESNT_NEED_PERMISSION);
                                                   }
                                                }
                                                §§push(this.buildNowButton);
                                                if(!_loc4_)
                                                {
                                                   addr349:
                                                   §§push(LocaUtils.getString("rcl.booklayer.architect","rcl.booklayer.architect.button.buyPermission.tooltip"));
                                                   if(_loc5_ || _loc1_)
                                                   {
                                                      addr360:
                                                      §§pop().toolTip = §§pop();
                                                      if(_loc5_)
                                                      {
                                                      }
                                                      addr423:
                                                      §§push(this.buildNowButton);
                                                      if(_loc4_)
                                                      {
                                                      }
                                                   }
                                                   else
                                                   {
                                                      addr420:
                                                      §§pop().toolTip = §§pop();
                                                      if(!_loc4_)
                                                      {
                                                         §§goto(addr423);
                                                      }
                                                   }
                                                   addr482:
                                                   §§push(this.buildNowButton);
                                                   if(_loc5_)
                                                   {
                                                      addr486:
                                                      §§push(this._data);
                                                      if(_loc5_)
                                                      {
                                                         addr490:
                                                         §§push(§§pop().userCanAfford);
                                                         if(_loc5_ || _loc2_)
                                                         {
                                                            addr517:
                                                            §§push(!§§pop());
                                                            if(_loc5_ || _loc3_)
                                                            {
                                                               addr506:
                                                               §§push(§§pop());
                                                               if(!_loc4_)
                                                               {
                                                                  if(§§pop())
                                                                  {
                                                                     if(_loc4_ && _loc1_)
                                                                     {
                                                                     }
                                                                  }
                                                                  addr526:
                                                                  §§push(§§pop());
                                                               }
                                                               if(§§pop())
                                                               {
                                                                  addr544:
                                                                  if(!_loc4_)
                                                                  {
                                                                     addr530:
                                                                     §§pop();
                                                                     addr531:
                                                                     §§push(this._data);
                                                                  }
                                                                  §§push(!§§pop());
                                                               }
                                                            }
                                                            §§pop();
                                                            if(_loc5_)
                                                            {
                                                            }
                                                            §§goto(addr531);
                                                         }
                                                         addr545:
                                                         §§pop().showPlus = §§pop();
                                                         addr546:
                                                         var _loc1_:CenterItemDataVo = new CenterItemDataVo();
                                                         var _loc2_:* = false;
                                                         if(!(_loc4_ && Boolean(_loc1_)))
                                                         {
                                                            §§push(this._data);
                                                            if(!(_loc4_ && _loc3_))
                                                            {
                                                               §§push(§§pop().permissionBuyable);
                                                               if(!_loc4_)
                                                               {
                                                                  if(§§pop())
                                                                  {
                                                                     if(_loc4_)
                                                                     {
                                                                     }
                                                                     §§goto(addr603);
                                                                  }
                                                                  §§goto(addr597);
                                                               }
                                                               §§goto(addr594);
                                                            }
                                                            addr576:
                                                            if(§§pop().permission.permissionsBought < this._data.permission.config.buyCap)
                                                            {
                                                               if(_loc5_)
                                                               {
                                                                  addr594:
                                                                  _loc2_ = §§pop();
                                                                  if(_loc5_)
                                                                  {
                                                                     addr597:
                                                                     _loc1_.blueprintVO = this._data;
                                                                     if(_loc5_)
                                                                     {
                                                                     }
                                                                     §§goto(addr603);
                                                                  }
                                                                  addr603:
                                                                  this.center.data = _loc1_;
                                                                  return;
                                                                  §§push(true);
                                                               }
                                                               §§goto(addr603);
                                                            }
                                                            §§goto(addr597);
                                                         }
                                                         §§goto(addr576);
                                                         §§push(this._data);
                                                      }
                                                      §§push(§§pop().state == BlueprintVo.STATE_FULLY_CONSTRUCTED_AVAILABLE);
                                                      if(_loc5_ || Boolean(_loc1_))
                                                      {
                                                         §§goto(addr544);
                                                      }
                                                      §§goto(addr545);
                                                   }
                                                }
                                                addr459:
                                                §§push(this._data);
                                                if(_loc5_)
                                                {
                                                   §§push(§§pop().locked);
                                                   if(_loc5_)
                                                   {
                                                      addr466:
                                                      §§push(!§§pop());
                                                      if(!(_loc4_ && Boolean(this)))
                                                      {
                                                         addr474:
                                                         §§pop().enabled = §§pop();
                                                         if(_loc5_ || Boolean(_loc1_))
                                                         {
                                                            §§goto(addr482);
                                                         }
                                                         §§goto(addr546);
                                                      }
                                                      §§goto(addr517);
                                                   }
                                                   §§goto(addr530);
                                                }
                                                §§goto(addr490);
                                             }
                                             addr522:
                                             §§push(Boolean(this.buildNowButton.enabled));
                                             if(_loc5_)
                                             {
                                                §§goto(addr526);
                                             }
                                             §§goto(addr544);
                                          }
                                          addr385:
                                          §§push(this.buildNowButton);
                                          if(!(_loc4_ && Boolean(_loc1_)))
                                          {
                                             §§push(false);
                                             if(_loc5_ || _loc2_)
                                             {
                                                §§pop().showSparkle = §§pop();
                                                if(!_loc4_)
                                                {
                                                   §§push(this.buildNowButton);
                                                   if(_loc4_)
                                                   {
                                                   }
                                                }
                                                §§goto(addr490);
                                             }
                                             §§goto(addr506);
                                          }
                                          §§goto(addr459);
                                       }
                                       §§pop().toolTip = §§pop();
                                       if(_loc5_)
                                       {
                                          §§push(this.buildNowButton);
                                          if(!(_loc4_ && _loc2_))
                                          {
                                             §§push("button_icon_build");
                                             if(_loc5_)
                                             {
                                                §§pop().imageNameLeft = §§pop();
                                                if(_loc5_ || Boolean(_loc1_))
                                                {
                                                   §§push(this.buildNowButton);
                                                   if(_loc5_)
                                                   {
                                                      §§push("gui_popups_paperPopup");
                                                      if(!(_loc4_ && Boolean(this)))
                                                      {
                                                         §§pop().libNameLeft = §§pop();
                                                         if(!(_loc4_ && Boolean(_loc1_)))
                                                         {
                                                            §§push(this.buildNowButton);
                                                            if(_loc5_ || _loc2_)
                                                            {
                                                               §§push(this.buildNowButton);
                                                               if(!_loc4_)
                                                               {
                                                                  §§push("");
                                                                  if(_loc5_ || Boolean(this))
                                                                  {
                                                                     addr276:
                                                                     §§push(§§pop());
                                                                     if(!(_loc4_ && _loc3_))
                                                                     {
                                                                        var _loc3_:* = §§pop();
                                                                        if(!(_loc4_ && Boolean(_loc1_)))
                                                                        {
                                                                           §§pop().libNameRight = §§pop();
                                                                           if(_loc5_ || _loc3_)
                                                                           {
                                                                              §§push(_loc3_);
                                                                              if(_loc5_)
                                                                              {
                                                                                 if(!_loc4_)
                                                                                 {
                                                                                    §§pop().imageNameRight = §§pop();
                                                                                    if(_loc4_ && Boolean(this))
                                                                                    {
                                                                                       §§goto(addr289);
                                                                                    }
                                                                                 }
                                                                              }
                                                                              §§goto(addr360);
                                                                           }
                                                                           addr278:
                                                                           if(_loc4_)
                                                                           {
                                                                           }
                                                                           §§goto(addr360);
                                                                        }
                                                                        addr277:
                                                                        §§goto(addr278);
                                                                        §§push(_loc3_);
                                                                     }
                                                                     §§pop().libNameLeft = §§pop();
                                                                     §§goto(addr277);
                                                                  }
                                                                  else
                                                                  {
                                                                     addr274:
                                                                     §§push(§§pop());
                                                                  }
                                                                  _loc3_ = §§pop();
                                                                  §§goto(addr276);
                                                               }
                                                               §§goto(addr522);
                                                            }
                                                            §§goto(addr486);
                                                         }
                                                         §§goto(addr360);
                                                      }
                                                      addr377:
                                                      §§pop().imageNameRight = §§pop();
                                                      if(!(_loc4_ && _loc2_))
                                                      {
                                                         §§goto(addr385);
                                                      }
                                                   }
                                                   else
                                                   {
                                                      addr235:
                                                      §§push(LocaUtils.getThousendSeperatedNumber(this._data.price));
                                                      if(_loc5_)
                                                      {
                                                         §§pop().label = §§pop();
                                                         if(!(_loc4_ && Boolean(_loc1_)))
                                                         {
                                                            addr250:
                                                            §§push(this.buildNowButton);
                                                            if(!(_loc4_ && _loc3_))
                                                            {
                                                               §§push("gui_resources_icons");
                                                               if(!_loc4_)
                                                               {
                                                                  §§pop().libNameRight = §§pop();
                                                                  if(_loc4_)
                                                                  {
                                                                  }
                                                               }
                                                               §§goto(addr377);
                                                            }
                                                            addr269:
                                                            §§push(this.buildNowButton);
                                                            if(!_loc4_)
                                                            {
                                                               §§goto(addr274);
                                                               §§push("");
                                                            }
                                                            §§goto(addr522);
                                                         }
                                                         addr330:
                                                         §§push(this.buildNowButton);
                                                         if(!(_loc4_ && Boolean(_loc1_)))
                                                         {
                                                            §§push(true);
                                                            if(_loc5_)
                                                            {
                                                               §§pop().showSparkle = §§pop();
                                                               if(_loc5_)
                                                               {
                                                                  §§goto(addr345);
                                                               }
                                                            }
                                                            §§goto(addr517);
                                                         }
                                                         §§goto(addr530);
                                                      }
                                                   }
                                                   §§goto(addr281);
                                                }
                                                §§goto(addr482);
                                             }
                                             addr327:
                                             §§pop().imageNameRight = §§pop();
                                             if(!_loc4_)
                                             {
                                                §§goto(addr330);
                                             }
                                             §§goto(addr482);
                                          }
                                          addr319:
                                          §§push("dd_button_icon");
                                          if(_loc5_ || Boolean(this))
                                          {
                                             §§goto(addr327);
                                          }
                                          else
                                          {
                                             §§goto(addr377);
                                          }
                                       }
                                       else
                                       {
                                          addr226:
                                          §§push(this.buildNowButton);
                                          if(_loc5_ || _loc3_)
                                          {
                                             §§goto(addr235);
                                          }
                                       }
                                    }
                                    addr409:
                                    §§push(LocaUtils.getString("rcl.booklayer.architect","rcl.booklayer.architect.button.buy.tooltip"));
                                    if(!(_loc4_ && Boolean(_loc1_)))
                                    {
                                       §§goto(addr420);
                                    }
                                    §§goto(addr486);
                                 }
                                 §§push(this.buildNowButton);
                                 if(!_loc4_)
                                 {
                                    §§goto(addr269);
                                 }
                                 §§goto(addr349);
                              }
                              addr445:
                              §§push(§§pop());
                              if(_loc5_ || _loc2_)
                              {
                                 if(§§pop())
                                 {
                                    if(!_loc4_)
                                    {
                                       §§pop();
                                       if(_loc5_)
                                       {
                                          §§goto(addr281);
                                       }
                                       §§goto(addr486);
                                    }
                                 }
                                 §§goto(addr474);
                              }
                              §§goto(addr506);
                           }
                           addr427:
                           §§push(this.buildNowButton);
                           if(!(_loc4_ && Boolean(this)))
                           {
                              §§push(Boolean(§§pop().enabled));
                              if(_loc5_ || _loc2_)
                              {
                                 §§goto(addr445);
                              }
                              §§goto(addr474);
                           }
                           §§goto(addr522);
                        }
                        addr315:
                        §§push(this.buildNowButton);
                        if(_loc5_)
                        {
                           §§goto(addr319);
                        }
                        §§goto(addr427);
                     }
                     else
                     {
                        §§push(this.buildNowButton);
                        if(_loc5_ || Boolean(_loc1_))
                        {
                           §§push(true);
                           if(!(_loc4_ && Boolean(this)))
                           {
                              §§pop().enabled = §§pop();
                              if(_loc5_ || Boolean(this))
                              {
                                 §§goto(addr226);
                              }
                              §§goto(addr250);
                           }
                           §§goto(addr466);
                        }
                     }
                     addr376:
                     §§goto(addr377);
                     §§push("layer_cc_icon");
                  }
                  if(§§pop() == §§pop())
                  {
                     if(!_loc4_)
                     {
                        §§push(this.buildNowButton);
                        if(_loc5_)
                        {
                           §§goto(addr376);
                        }
                        §§goto(addr409);
                     }
                     §§goto(addr490);
                  }
                  §§goto(addr360);
               }
               §§push(BlueprintVo.STATE_BUY_MORE_WITH_RC);
               if(!_loc4_)
               {
                  if(§§pop() == §§pop())
                  {
                     if(_loc5_)
                     {
                        §§goto(addr315);
                     }
                     §§goto(addr330);
                  }
                  else
                  {
                     §§push(this._data);
                  }
                  §§goto(addr360);
               }
               §§goto(addr369);
            }
            §§goto(addr367);
            §§push(§§pop().state);
         }
         §§goto(addr360);
      }
      
      private function _ArchitectTemplate_Ground_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.height = 25;
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.verticalAlign = "middle";
                  if(_loc3_ || _loc2_)
                  {
                     _loc1_.horizontalAlign = "center";
                     if(!_loc2_)
                     {
                        _loc1_.top = -9;
                        if(_loc3_)
                        {
                           _loc1_.mxmlContent = [this._ArchitectTemplate_Ground_LocaLabel1_i()];
                           if(_loc3_ || _loc2_)
                           {
                           }
                        }
                     }
                  }
               }
               §§goto(addr99);
            }
            §§goto(addr96);
         }
         if(!_loc1_.document)
         {
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               addr96:
               _loc1_.document = this;
               §§goto(addr99);
            }
         }
         addr99:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Ground_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.maxWidth = 690;
            if(_loc2_ && _loc2_)
            {
            }
            §§goto(addr62);
         }
         _loc1_.maxDisplayedLines = 2;
         if(!_loc2_)
         {
            _loc1_.styleName = "flavorText";
            if(_loc3_ || _loc3_)
            {
            }
            §§goto(addr74);
         }
         _loc1_.id = "flavorText";
         if(!_loc2_)
         {
            addr62:
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  addr74:
                  _loc1_.document = this;
                  if(_loc3_ || Boolean(_loc1_))
                  {
                  }
                  addr89:
                  BindingManager.executeBindings(this,"flavorText",this.flavorText);
               }
               §§goto(addr95);
            }
            this.flavorText = _loc1_;
            if(!_loc2_)
            {
               §§goto(addr89);
            }
            §§goto(addr95);
         }
         addr95:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Ground_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(!_loc2_)
         {
            _loc1_.width = 240;
            if(_loc3_)
            {
               _loc1_.height = 300;
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.left = 4;
                  if(_loc3_)
                  {
                     _loc1_.bottom = 40;
                     if(!_loc2_)
                     {
                        _loc1_.verticalAlign = "middle";
                        if(_loc3_ || Boolean(_loc1_))
                        {
                        }
                     }
                     addr86:
                     _loc1_.document = this;
                  }
               }
               §§goto(addr89);
            }
            §§goto(addr76);
         }
         _loc1_.mxmlContent = [this._ArchitectTemplate_Ground_BuildingCostComponent1_i()];
         if(!_loc2_)
         {
            addr76:
            if(!_loc1_.document)
            {
               if(_loc3_ || _loc2_)
               {
                  §§goto(addr86);
               }
            }
            addr89:
            return _loc1_;
         }
         §§goto(addr86);
      }
      
      private function _ArchitectTemplate_Ground_BuildingCostComponent1_i() : BuildingCostComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BuildingCostComponent = new BuildingCostComponent();
         if(_loc2_ || _loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || _loc3_)
            {
               _loc1_.top = 0;
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  _loc1_.height = 115;
                  if(_loc3_ && _loc3_)
                  {
                  }
               }
               addr88:
               this.costComponent = _loc1_;
               if(!(_loc3_ && Boolean(this)))
               {
                  addr98:
                  BindingManager.executeBindings(this,"costComponent",this.costComponent);
               }
            }
            _loc1_.id = "costComponent";
            if(_loc2_ || _loc2_)
            {
               if(!_loc1_.document)
               {
                  if(!_loc3_)
                  {
                     _loc1_.document = this;
                     if(_loc3_)
                     {
                     }
                  }
               }
               §§goto(addr88);
            }
            §§goto(addr98);
         }
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Ground_VGroup2_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(_loc3_)
         {
            _loc1_.left = 240;
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.right = 220;
               if(_loc3_)
               {
                  _loc1_.height = 300;
                  if(!_loc2_)
                  {
                     _loc1_.bottom = 15;
                     if(_loc3_ || Boolean(this))
                     {
                     }
                     addr77:
                     _loc1_.gap = 15;
                     if(!(_loc2_ && Boolean(_loc1_)))
                     {
                        addr94:
                        _loc1_.mxmlContent = [this._ArchitectTemplate_Ground_DetailsCenterComponent1_i(),this._ArchitectTemplate_Ground_MultistateButton1_i()];
                        if(_loc3_ || _loc3_)
                        {
                           if(!_loc1_.document)
                           {
                              if(_loc3_)
                              {
                              }
                           }
                        }
                     }
                  }
                  §§goto(addr116);
               }
               _loc1_.verticalAlign = "top";
               if(_loc2_ && Boolean(_loc1_))
               {
               }
               §§goto(addr77);
            }
            _loc1_.horizontalAlign = "center";
            if(_loc3_ || _loc3_)
            {
               §§goto(addr77);
            }
            §§goto(addr94);
         }
         _loc1_.document = this;
         addr116:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Ground_DetailsCenterComponent1_i() : DetailsCenterComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:DetailsCenterComponent = new DetailsCenterComponent();
         if(!_loc2_)
         {
            _loc1_.id = "center";
            if(!(_loc2_ && Boolean(this)))
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                     _loc1_.document = this;
                     if(_loc2_)
                     {
                     }
                  }
               }
            }
            §§goto(addr70);
         }
         this.center = _loc1_;
         if(!(_loc2_ && _loc3_))
         {
            BindingManager.executeBindings(this,"center",this.center);
         }
         addr70:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Ground_MultistateButton1_i() : MultistateButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:MultistateButton = new MultistateButton();
         if(_loc3_)
         {
            _loc1_.width = 204;
            if(_loc3_ || _loc3_)
            {
               _loc1_.imageNameLeft = "button_icon_build";
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  _loc1_.libNameLeft = "gui_popups_paperPopup";
                  if(_loc3_ || _loc2_)
                  {
                     _loc1_.id = "buildNowButton";
                     if(_loc3_)
                     {
                     }
                     §§goto(addr94);
                  }
                  addr67:
                  _loc1_.document = this;
                  if(_loc3_ || _loc3_)
                  {
                  }
                  §§goto(addr94);
               }
               addr84:
               this.buildNowButton = _loc1_;
               if(_loc3_ || Boolean(_loc1_))
               {
               }
               §§goto(addr94);
            }
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               §§goto(addr67);
            }
            addr94:
            BindingManager.executeBindings(this,"buildNowButton",this.buildNowButton);
            return _loc1_;
         }
         §§goto(addr84);
      }
      
      private function _ArchitectTemplate_Ground_VGroup3_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!_loc3_)
         {
            _loc1_.width = 225;
            if(_loc2_ || _loc2_)
            {
               _loc1_.height = 290;
               if(_loc2_)
               {
               }
               §§goto(addr85);
            }
            §§goto(addr80);
         }
         _loc1_.right = -5;
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.bottom = 40;
            if(_loc3_ && _loc3_)
            {
            }
            §§goto(addr80);
         }
         _loc1_.verticalAlign = "middle";
         if(!_loc3_)
         {
            _loc1_.mxmlContent = [this._ArchitectTemplate_Ground_StickyNoteComponent1_i()];
            if(_loc2_)
            {
               addr80:
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                     §§goto(addr85);
                  }
               }
            }
            §§goto(addr85);
         }
         addr85:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Ground_StickyNoteComponent1_i() : StickyNoteComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:StickyNoteComponent = new StickyNoteComponent();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.percentWidth = 100;
            if(!_loc3_)
            {
               _loc1_.bottom = 28;
               if(_loc2_)
               {
                  _loc1_.height = 126;
                  if(_loc2_ || Boolean(this))
                  {
                     _loc1_.tapeLeft = true;
                     if(_loc2_)
                     {
                     }
                  }
                  §§goto(addr101);
               }
               _loc1_.tapeRight = true;
               if(_loc3_)
               {
               }
               addr66:
               _loc1_.mxmlContentFactory = new DeferredInstanceFromFunction(this._ArchitectTemplate_Ground_Array6_c);
               if(!_loc3_)
               {
                  _loc1_.id = "restrictionGroup";
                  if(_loc2_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_ || Boolean(this))
                        {
                        }
                     }
                     §§goto(addr101);
                  }
               }
               _loc1_.document = this;
               if(!_loc3_)
               {
                  §§goto(addr101);
               }
            }
            _loc1_.visible = false;
            if(_loc2_)
            {
               §§goto(addr66);
            }
            §§goto(addr101);
         }
         BindingManager.executeBindings(this,"restrictionGroup",this.restrictionGroup);
         addr101:
         this.restrictionGroup = _loc1_;
         if(_loc2_)
         {
         }
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Ground_Array6_c() : Array
      {
         return [this._ArchitectTemplate_Ground_DynamicImageButton1_i(),this._ArchitectTemplate_Ground_VGroup4_c()];
      }
      
      private function _ArchitectTemplate_Ground_DynamicImageButton1_i() : DynamicImageButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:DynamicImageButton = new DynamicImageButton();
         if(_loc3_)
         {
            _loc1_.styleName = "featureInfoButton";
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.right = 8;
               if(!_loc2_)
               {
                  _loc1_.top = -10;
                  if(_loc3_)
                  {
                     _loc1_.addEventListener("click",this.__restrictionFeatureButton_click);
                     if(_loc2_)
                     {
                     }
                     addr91:
                     BindingManager.executeBindings(this,"restrictionFeatureButton",this.restrictionFeatureButton);
                  }
                  addr81:
                  _loc1_.document = this;
                  if(!_loc2_)
                  {
                     addr86:
                     this.restrictionFeatureButton = _loc1_;
                     if(_loc2_)
                     {
                     }
                  }
                  §§goto(addr91);
               }
               _loc1_.id = "restrictionFeatureButton";
               if(_loc3_ || _loc3_)
               {
               }
               §§goto(addr86);
            }
            if(!_loc1_.document)
            {
               if(!(_loc2_ && _loc3_))
               {
                  §§goto(addr81);
               }
               §§goto(addr91);
            }
            §§goto(addr86);
         }
         return _loc1_;
      }
      
      public function __restrictionFeatureButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc2_)
         {
            this.handleRestrictionFeatureClick();
         }
      }
      
      private function _ArchitectTemplate_Ground_VGroup4_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.horizontalCenter = 0;
            if(_loc2_)
            {
               _loc1_.paddingTop = 7;
               if(_loc2_)
               {
               }
               addr72:
               _loc1_.document = this;
            }
            §§goto(addr75);
         }
         _loc1_.mxmlContent = [this._ArchitectTemplate_Ground_PostitHeaderComponent1_i(),this._ArchitectTemplate_Ground_HGroup2_c()];
         if(_loc2_ || Boolean(this))
         {
            if(!_loc1_.document)
            {
               if(_loc2_ || _loc2_)
               {
                  §§goto(addr72);
               }
            }
         }
         addr75:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Ground_PostitHeaderComponent1_i() : PostitHeaderComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:PostitHeaderComponent = new PostitHeaderComponent();
         if(!_loc3_)
         {
            _loc1_.id = "restrictionHeader";
            if(!_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ && Boolean(_loc1_))
                  {
                  }
               }
               §§goto(addr58);
            }
            _loc1_.document = this;
            if(!(_loc3_ && _loc2_))
            {
               §§goto(addr58);
            }
         }
         BindingManager.executeBindings(this,"restrictionHeader",this.restrictionHeader);
         addr58:
         this.restrictionHeader = _loc1_;
         if(_loc3_)
         {
         }
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Ground_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.horizontalAlign = "left";
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.verticalAlign = "middle";
               if(_loc3_)
               {
               }
               §§goto(addr63);
            }
         }
         _loc1_.mxmlContent = [this._ArchitectTemplate_Ground_BriskImageDynaLib1_i(),this._ArchitectTemplate_Ground_LocaLabel2_i()];
         if(!_loc2_)
         {
            addr63:
            if(!_loc1_.document)
            {
               if(!_loc2_)
               {
                  addr68:
                  _loc1_.document = this;
               }
            }
            return _loc1_;
         }
         §§goto(addr68);
      }
      
      private function _ArchitectTemplate_Ground_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.dynaBmpSourceName = "restriction_icon_farmland";
               if(_loc2_ || _loc3_)
               {
                  _loc1_.id = "restrictionGfx";
                  if(!_loc3_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_)
                        {
                        }
                     }
                     addr68:
                     this.restrictionGfx = _loc1_;
                     if(_loc2_ || Boolean(_loc1_))
                     {
                     }
                  }
               }
               _loc1_.document = this;
               if(_loc2_)
               {
                  §§goto(addr68);
               }
            }
            §§goto(addr84);
         }
         BindingManager.executeBindings(this,"restrictionGfx",this.restrictionGfx);
         addr84:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Ground_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc3_)
         {
            _loc1_.styleName = "miniLayerFlavourText";
            if(!_loc3_)
            {
               _loc1_.id = "restrictionName";
               if(_loc2_ || Boolean(this))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                        _loc1_.document = this;
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
               addr68:
               BindingManager.executeBindings(this,"restrictionName",this.restrictionName);
            }
            §§goto(addr74);
         }
         this.restrictionName = _loc1_;
         if(_loc2_ || _loc2_)
         {
            §§goto(addr68);
         }
         addr74:
         return _loc1_;
      }
      
      public function ___ArchitectTemplate_Ground_Group1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            this.handleCreationComplete(param1);
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get buildNowButton() : MultistateButton
      {
         return this._597326554buildNowButton;
      }
      
      public function set buildNowButton(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._597326554buildNowButton;
         if(!(_loc4_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(param1)))
               {
                  this._597326554buildNowButton = param1;
                  if(!_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"buildNowButton",_loc2_,param1));
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get center() : DetailsCenterComponent
      {
         return this._1364013995center;
      }
      
      public function set center(param1:DetailsCenterComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1364013995center;
         if(!(_loc3_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._1364013995center = param1;
                  if(_loc3_ && Boolean(this))
                  {
                  }
                  addr65:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"center",_loc2_,param1));
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_ || Boolean(param1))
                  {
                     §§goto(addr65);
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get costComponent() : BuildingCostComponent
      {
         return this._1253508016costComponent;
      }
      
      public function set costComponent(param1:BuildingCostComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1253508016costComponent;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ && Boolean(param1))
               {
               }
            }
            §§goto(addr73);
         }
         this._1253508016costComponent = param1;
         if(!(_loc3_ && _loc3_))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_ || _loc3_)
               {
               }
            }
            §§goto(addr73);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"costComponent",_loc2_,param1));
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get flavorText() : LocaLabel
      {
         return this._1684755691flavorText;
      }
      
      public function set flavorText(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1684755691flavorText;
         if(_loc3_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._1684755691flavorText = param1;
                  if(_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr62);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"flavorText",_loc2_,param1));
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get restrictionFeatureButton() : DynamicImageButton
      {
         return this._188635812restrictionFeatureButton;
      }
      
      public function set restrictionFeatureButton(param1:DynamicImageButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._188635812restrictionFeatureButton;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(param1)))
               {
                  this._188635812restrictionFeatureButton = param1;
                  if(_loc4_ || _loc3_)
                  {
                  }
                  addr65:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"restrictionFeatureButton",_loc2_,param1));
               }
            }
            §§goto(addr73);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_ || Boolean(this))
            {
               §§goto(addr65);
            }
         }
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get restrictionGfx() : BriskImageDynaLib
      {
         return this._294445069restrictionGfx;
      }
      
      public function set restrictionGfx(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._294445069restrictionGfx;
         if(!(_loc3_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || _loc3_)
               {
                  this._294445069restrictionGfx = param1;
                  if(_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ || Boolean(this))
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"restrictionGfx",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get restrictionGroup() : StickyNoteComponent
      {
         return this._505777645restrictionGroup;
      }
      
      public function set restrictionGroup(param1:StickyNoteComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._505777645restrictionGroup;
         if(_loc4_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && _loc3_))
               {
                  this._505777645restrictionGroup = param1;
                  if(_loc3_ && Boolean(param1))
                  {
                  }
               }
               addr70:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"restrictionGroup",_loc2_,param1));
            }
            §§goto(addr78);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_ || Boolean(this))
            {
               §§goto(addr70);
            }
         }
         addr78:
      }
      
      [Bindable(event="propertyChange")]
      public function get restrictionHeader() : PostitHeaderComponent
      {
         return this._1516951929restrictionHeader;
      }
      
      public function set restrictionHeader(param1:PostitHeaderComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1516951929restrictionHeader;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ && Boolean(_loc2_))
               {
               }
               addr49:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_ || Boolean(param1))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"restrictionHeader",_loc2_,param1));
                  }
               }
            }
            §§goto(addr68);
         }
         this._1516951929restrictionHeader = param1;
         if(!_loc3_)
         {
            §§goto(addr49);
         }
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get restrictionName() : LocaLabel
      {
         return this._538066039restrictionName;
      }
      
      public function set restrictionName(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._538066039restrictionName;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(this))
               {
                  this._538066039restrictionName = param1;
                  if(_loc4_)
                  {
                  }
               }
               addr54:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"restrictionName",_loc2_,param1));
            }
            §§goto(addr62);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc4_)
            {
               §§goto(addr54);
            }
         }
         addr62:
      }
   }
}

