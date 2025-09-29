package net.bigpoint.cityrama.view.citysquare.ui.components
{
   import mx.binding.BindingManager;
   import mx.core.DeferredInstanceFromFunction;
   import mx.core.IFlexModuleFactory;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import net.bigpoint.cityrama.view.citysquare.ui.vo.CitySquareEventFailVo;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.BriskMCDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.PaperPopupWindow;
   import net.bigpoint.cityrama.view.common.components.StepMarkerBarComponent;
   import net.bigpoint.cityrama.view.common.components.StickyNoteComponent;
   import net.bigpoint.cityrama.view.common.components.TimerBarComponent;
   import net.bigpoint.util.LocaUtils;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   
   public class CitySquareEventFailPopup extends PaperPopupWindow
   {
      public static const BUY_REWARD:String = "BUY_REWARD";
      
      public static const CANCEL_BUY_REWARD:String = "CANCEL_BUY_REWARD";
      
      public static const OPEN_TREASURY:String = "OPEN_TREASURY";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!(_loc2_ && CitySquareEventFailPopup))
      {
         BUY_REWARD = "BUY_REWARD";
         if(_loc1_ || _loc1_)
         {
            CANCEL_BUY_REWARD = "CANCEL_BUY_REWARD";
            if(_loc2_)
            {
            }
         }
         OPEN_TREASURY = "OPEN_TREASURY";
         if(_loc2_)
         {
         }
         §§goto(addr73);
      }
      
      private static var _skinParts:Object = {
         "moveArea":false,
         "closeButton":false,
         "controlBarGroup":false,
         "contentGroup":false,
         "backButton":false,
         "tabBar":false,
         "sideMenu":false,
         "titleDisplay":false
      };
      
      addr73:
      
      private var _1577357232challengeProgress:StepMarkerBarComponent;
      
      private var _800887486flavourText:LocaLabel;
      
      private var _177606215infoIcon:BriskImageDynaLib;
      
      private var _856513103noSaleContent:EventFailNoSaleContentComponent;
      
      private var _1007961934noSaleContentGroup:Group;
      
      private var _2112922897polaroidImage:BriskImageDynaLib;
      
      private var _2110508920polaroidLabel:LocaLabel;
      
      private var _1903419639progressBarComponent:TimerBarComponent;
      
      private var _1758101966saleContent:EventFailSaleContentComponent;
      
      private var _33974419saleContentGroup:Group;
      
      private var _2127489781saleCountdownGroup:Group;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:CitySquareEventFailVo;
      
      private var _isDirty:Boolean;
      
      public function CitySquareEventFailPopup()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && Boolean(this)))
         {
            super();
            if(_loc2_ || Boolean(this))
            {
               mx_internal::_document = this;
               if(_loc2_)
               {
                  this.styleName = "citysquare";
                  if(_loc2_)
                  {
                  }
               }
               addr61:
               this.width = 785;
               if(_loc2_)
               {
                  this.height = 430;
                  if(_loc2_ || _loc2_)
                  {
                  }
                  §§goto(addr96);
               }
               this.mxmlContentFactory = new DeferredInstanceFromFunction(this._CitySquareEventFailPopup_Array1_c);
               if(_loc1_)
               {
               }
               §§goto(addr96);
            }
            this.addEventListener("creationComplete",this.___CitySquareEventFailPopup_PaperPopupWindow1_creationComplete);
            addr96:
            return;
         }
         this.showBackButton = false;
         if(_loc1_ && _loc2_)
         {
         }
         §§goto(addr61);
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            super.moduleFactory = param1;
            if(_loc2_ || _loc3_)
            {
            }
            §§goto(addr50);
         }
         if(this.__moduleFactoryInitialized)
         {
            if(!(_loc3_ && _loc2_))
            {
               return;
            }
         }
         addr50:
         this.__moduleFactoryInitialized = true;
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || Boolean(this))
         {
            super.initialize();
         }
      }
      
      override protected function commitProperties() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc1_)
         {
            super.commitProperties();
            if(_loc2_ && _loc3_)
            {
            }
            addr280:
            this.progressBarComponent.data = this._data.timerData;
            if(!_loc2_)
            {
               addr394:
               this.challengeProgress.data = this._data.eventProgress;
               addr288:
            }
            §§goto(addr400);
         }
         §§push(this._data);
         if(_loc3_)
         {
            §§push(§§pop());
            if(!_loc2_)
            {
               if(§§pop())
               {
                  if(!(_loc2_ && _loc3_))
                  {
                     §§pop();
                     if(_loc3_)
                     {
                        §§push(this._isDirty);
                        if(_loc3_)
                        {
                        }
                     }
                     addr325:
                     this.saleContentGroup.includeInLayout = this.saleContentGroup.visible = false;
                     if(_loc3_ || Boolean(this))
                     {
                        §§goto(addr343);
                     }
                     §§goto(addr394);
                  }
               }
               addr54:
               if(§§pop())
               {
                  if(_loc3_)
                  {
                     this._isDirty = false;
                     if(_loc3_ || Boolean(this))
                     {
                        §§push(this.polaroidImage);
                        if(!_loc2_)
                        {
                           addr140:
                           §§push(this._data);
                           if(!(_loc2_ && _loc3_))
                           {
                              §§push(§§pop().polaroidData);
                              if(!(_loc2_ && Boolean(this)))
                              {
                                 §§push(§§pop().dynaSwfName);
                                 if(!_loc2_)
                                 {
                                    §§pop().dynaSWFFileName = §§pop();
                                    addr136:
                                    if(!(_loc2_ && Boolean(this)))
                                    {
                                       §§push(this.polaroidImage);
                                       if(_loc3_ || Boolean(this))
                                       {
                                          §§push(this._data);
                                          if(!(_loc2_ && _loc2_))
                                          {
                                             §§push(§§pop().polaroidData);
                                             if(_loc3_)
                                             {
                                                §§push(§§pop().dynaLibName);
                                                if(_loc2_ && Boolean(this))
                                                {
                                                }
                                                addr142:
                                                §§pop().dynaBmpSourceName = §§pop();
                                                if(_loc3_ || Boolean(this))
                                                {
                                                }
                                                addr249:
                                                §§push(this.polaroidLabel);
                                                if(!(_loc2_ && _loc2_))
                                                {
                                                   §§push(LocaUtils.getString("rcl.citysquare.popup.fail","rcl.citysquare.popup.fail.polaroidText.sale"));
                                                   if(_loc3_)
                                                   {
                                                      §§pop().text = §§pop();
                                                      if(!_loc2_)
                                                      {
                                                         addr267:
                                                         this.saleCountdownGroup.includeInLayout = this.saleCountdownGroup.visible = true;
                                                         if(_loc3_)
                                                         {
                                                            §§goto(addr280);
                                                         }
                                                         else
                                                         {
                                                            addr316:
                                                            §§push(this.polaroidLabel);
                                                         }
                                                      }
                                                      §§goto(addr288);
                                                   }
                                                   addr322:
                                                   §§pop().text = §§pop();
                                                   if(!_loc2_)
                                                   {
                                                      §§goto(addr325);
                                                   }
                                                   §§goto(addr361);
                                                }
                                                §§goto(addr322);
                                                §§push(LocaUtils.getString("rcl.citysquare.popup.fail","rcl.citysquare.popup.fail.polaroidText.noSale"));
                                             }
                                          }
                                       }
                                    }
                                    §§push(this.polaroidImage);
                                 }
                                 §§pop().dynaLibName = §§pop();
                                 if(!(_loc2_ && _loc2_))
                                 {
                                    §§goto(addr136);
                                 }
                                 §§goto(addr343);
                              }
                              addr141:
                              §§goto(addr142);
                              §§push(§§pop().dynaBmpName);
                           }
                           §§goto(addr141);
                           §§push(§§pop().polaroidData);
                        }
                        §§goto(addr140);
                        §§push(this._data);
                     }
                     §§push(this._data);
                     if(_loc2_)
                     {
                     }
                     addr291:
                     if(§§pop().state == CitySquareEventFailVo.STATE_NOSALE)
                     {
                        if(!(_loc2_ && _loc3_))
                        {
                           addr308:
                           this.flavourText.text = LocaUtils.getString("rcl.citysquare.popup.fail","rcl.citysquare.popup.fail.flavour.noSale");
                           addr304:
                           if(!(_loc2_ && _loc2_))
                           {
                              §§goto(addr316);
                           }
                           §§goto(addr343);
                        }
                        §§goto(addr325);
                     }
                     §§goto(addr394);
                  }
                  addr231:
                  §§push(this.flavourText);
                  if(_loc3_)
                  {
                     §§push(LocaUtils.getString("rcl.citysquare.popup.fail","rcl.citysquare.popup.fail.flavour.sale"));
                     if(!_loc2_)
                     {
                        §§pop().text = §§pop();
                        if(_loc3_ || _loc2_)
                        {
                           §§goto(addr249);
                        }
                        §§goto(addr267);
                     }
                     §§goto(addr343);
                  }
                  else
                  {
                     §§goto(addr304);
                  }
               }
               §§goto(addr280);
            }
            §§goto(addr54);
            §§push(§§pop());
         }
         §§push(§§pop().state);
         if(_loc3_)
         {
            §§push(CitySquareEventFailVo.STATE_SALE);
            if(!(_loc2_ && _loc3_))
            {
               if(§§pop() == §§pop())
               {
                  if(_loc3_ || _loc3_)
                  {
                     this.noSaleContentGroup.includeInLayout = this.noSaleContentGroup.visible = false;
                     if(_loc3_ || _loc3_)
                     {
                        this.saleContentGroup.includeInLayout = this.saleContentGroup.visible = true;
                        if(_loc2_ && _loc3_)
                        {
                        }
                        §§goto(addr267);
                     }
                     this.saleContent.setData(this._data.rewardData,this._data.price,this._data.affordable);
                     if(_loc3_)
                     {
                        §§goto(addr231);
                     }
                     addr343:
                     this.noSaleContentGroup.includeInLayout = this.noSaleContentGroup.visible = true;
                     if(!(_loc2_ && _loc2_))
                     {
                        addr361:
                        this.noSaleContent.data = this._data.rewardData;
                        if(_loc2_ && _loc3_)
                        {
                        }
                        §§goto(addr400);
                     }
                     this.saleCountdownGroup.includeInLayout = this.saleCountdownGroup.visible = false;
                     if(_loc3_)
                     {
                     }
                     addr400:
                     return;
                  }
                  §§goto(addr361);
               }
               else
               {
                  §§goto(addr291);
                  §§push(this._data);
               }
               §§goto(addr394);
            }
         }
         §§goto(addr291);
      }
      
      private function handleCreationComplete() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            title = LocaUtils.getString("rcl.citysquare.popup.overview","rcl.citysquare.popup.overview.popupheader");
         }
      }
      
      public function set data(param1:CitySquareEventFailVo) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            if(!RandomUtilities.isEqual(param1,this._data))
            {
               if(_loc3_)
               {
               }
               addr45:
               invalidateProperties();
            }
            §§goto(addr47);
         }
         this._data = param1;
         if(_loc2_)
         {
            this._isDirty = true;
            if(!(_loc3_ && Boolean(this)))
            {
               §§goto(addr45);
            }
         }
         addr47:
      }
      
      private function _CitySquareEventFailPopup_Array1_c() : Array
      {
         return [this._CitySquareEventFailPopup_Group1_c()];
      }
      
      private function _CitySquareEventFailPopup_Group1_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.top = 24;
            if(_loc3_ || Boolean(this))
            {
            }
            §§goto(addr76);
         }
         _loc1_.mxmlContent = [this._CitySquareEventFailPopup_HGroup1_c(),this._CitySquareEventFailPopup_Group8_c()];
         if(!(_loc2_ && _loc3_))
         {
            if(!_loc1_.document)
            {
               if(!(_loc2_ && _loc3_))
               {
                  _loc1_.document = this;
               }
            }
         }
         addr76:
         return _loc1_;
      }
      
      private function _CitySquareEventFailPopup_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_ || _loc2_)
         {
            _loc1_.top = 45;
            if(!_loc3_)
            {
               _loc1_.percentWidth = 98;
               if(_loc2_ || Boolean(_loc1_))
               {
                  _loc1_.horizontalAlign = "center";
                  if(_loc2_ || _loc2_)
                  {
                     _loc1_.horizontalCenter = 0;
                     if(_loc2_)
                     {
                        _loc1_.gap = 1;
                        if(_loc2_)
                        {
                        }
                     }
                  }
               }
               addr87:
               _loc1_.document = this;
            }
            §§goto(addr90);
         }
         _loc1_.mxmlContent = [this._CitySquareEventFailPopup_Group2_c(),this._CitySquareEventFailPopup_Group5_c()];
         if(!_loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
               }
            }
            addr90:
            return _loc1_;
         }
         §§goto(addr87);
      }
      
      private function _CitySquareEventFailPopup_Group2_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_)
         {
            _loc1_.mxmlContent = [this._CitySquareEventFailPopup_StickyNoteComponent1_c(),this._CitySquareEventFailPopup_Group3_c(),this._CitySquareEventFailPopup_BriskMCDynaLib1_c(),this._CitySquareEventFailPopup_VGroup1_c()];
            if(_loc2_ || _loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ && _loc2_)
                  {
                  }
               }
            }
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      private function _CitySquareEventFailPopup_StickyNoteComponent1_c() : StickyNoteComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:StickyNoteComponent = new StickyNoteComponent();
         if(_loc3_ || _loc2_)
         {
            _loc1_.height = 85;
            if(_loc3_)
            {
               _loc1_.horizontalCenter = 0;
               if(_loc3_)
               {
                  _loc1_.top = 243;
                  if(_loc2_ && Boolean(_loc1_))
                  {
                  }
                  addr74:
                  _loc1_.document = this;
               }
               _loc1_.width = 185;
               if(_loc2_)
               {
               }
            }
            if(!_loc1_.document)
            {
               if(_loc3_ || Boolean(_loc1_))
               {
                  §§goto(addr74);
               }
            }
         }
         return _loc1_;
      }
      
      private function _CitySquareEventFailPopup_Group3_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.horizontalCenter = 0;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.top = 30;
               if(_loc2_)
               {
                  _loc1_.mxmlContent = [this._CitySquareEventFailPopup_BriskImageDynaLib1_c(),this._CitySquareEventFailPopup_BriskImageDynaLib2_i()];
                  if(_loc3_ && _loc3_)
                  {
                  }
                  §§goto(addr77);
               }
            }
         }
         if(!_loc1_.document)
         {
            if(_loc2_ || Boolean(this))
            {
               §§goto(addr77);
            }
         }
         addr77:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _CitySquareEventFailPopup_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaBmpSourceName = "quest_polaroidframe";
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.dynaLibName = "gui_popups_questPopup";
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  _loc1_.horizontalCenter = 0;
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr74);
            }
            §§goto(addr69);
         }
         _loc1_.verticalCenter = 0;
         if(_loc3_ || _loc3_)
         {
            addr69:
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  §§goto(addr74);
               }
            }
            §§goto(addr74);
         }
         addr74:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _CitySquareEventFailPopup_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.dynaLibName = "gui_popup_events";
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.horizontalCenter = -1;
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.verticalCenter = -1;
                  if(_loc3_ || Boolean(this))
                  {
                     _loc1_.id = "polaroidImage";
                     if(_loc3_)
                     {
                        if(!_loc1_.document)
                        {
                           if(!(_loc2_ && _loc3_))
                           {
                              _loc1_.document = this;
                              if(_loc2_ && Boolean(_loc1_))
                              {
                              }
                           }
                        }
                        this.polaroidImage = _loc1_;
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr105);
         }
         BindingManager.executeBindings(this,"polaroidImage",this.polaroidImage);
         addr105:
         return _loc1_;
      }
      
      private function _CitySquareEventFailPopup_BriskMCDynaLib1_c() : BriskMCDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskMCDynaLib = new BriskMCDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc3_ && _loc3_)
            {
            }
            _loc1_.top = 25;
            §§goto(addr51);
         }
         _loc1_.dynaMCSourceName = "stickytape_top";
         if(!_loc3_)
         {
            _loc1_.horizontalCenter = 0;
            if(!(_loc3_ && Boolean(this)))
            {
               addr51:
               if(!(_loc3_ && _loc2_))
               {
                  addr68:
                  if(!_loc1_.document)
                  {
                     if(_loc2_ || _loc2_)
                     {
                     }
                  }
                  §§goto(addr81);
               }
               _loc1_.document = this;
               addr81:
               return _loc1_;
            }
         }
         §§goto(addr68);
      }
      
      private function _CitySquareEventFailPopup_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(_loc3_)
         {
            _loc1_.height = 60;
            if(_loc3_)
            {
               _loc1_.horizontalCenter = 0;
               if(_loc3_)
               {
               }
               §§goto(addr40);
            }
            _loc1_.top = 255;
            if(_loc3_ || _loc3_)
            {
               §§goto(addr40);
            }
            §§goto(addr118);
         }
         _loc1_.paddingTop = 5;
         if(_loc3_)
         {
            addr40:
            _loc1_.width = 180;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.verticalAlign = "middle";
               if(!_loc2_)
               {
                  _loc1_.horizontalAlign = "center";
                  if(!(_loc2_ && _loc2_))
                  {
                     _loc1_.paddingLeft = 5;
                     if(!_loc2_)
                     {
                        _loc1_.paddingRight = 5;
                        if(_loc3_)
                        {
                        }
                        addr108:
                        if(!_loc1_.document)
                        {
                           if(!(_loc2_ && Boolean(_loc1_)))
                           {
                              addr118:
                              _loc1_.document = this;
                           }
                        }
                     }
                  }
               }
               §§goto(addr121);
            }
            _loc1_.paddingBottom = 5;
            if(!_loc2_)
            {
               _loc1_.mxmlContent = [this._CitySquareEventFailPopup_LocaLabel1_i(),this._CitySquareEventFailPopup_Group4_i()];
               if(_loc3_)
               {
                  §§goto(addr108);
               }
               §§goto(addr118);
            }
            addr121:
            return _loc1_;
         }
         §§goto(addr118);
      }
      
      private function _CitySquareEventFailPopup_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.percentWidth = 85;
            if(_loc2_)
            {
               _loc1_.styleName = "avatarText";
               if(_loc2_ || _loc2_)
               {
               }
               addr56:
               if(!_loc1_.document)
               {
                  if(!(_loc3_ && Boolean(_loc1_)))
                  {
                     addr66:
                     _loc1_.document = this;
                     if(_loc2_ || _loc3_)
                     {
                     }
                     BindingManager.executeBindings(this,"polaroidLabel",this.polaroidLabel);
                  }
                  §§goto(addr99);
               }
            }
            _loc1_.id = "polaroidLabel";
            if(!(_loc3_ && _loc3_))
            {
               §§goto(addr56);
            }
            §§goto(addr66);
         }
         this.polaroidLabel = _loc1_;
         if(!(_loc3_ && _loc3_))
         {
            §§goto(addr66);
         }
         addr99:
         return _loc1_;
      }
      
      private function _CitySquareEventFailPopup_Group4_i() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || _loc3_)
         {
            _loc1_.mxmlContent = [this._CitySquareEventFailPopup_TimerBarComponent1_i()];
            if(_loc3_)
            {
               _loc1_.id = "saleCountdownGroup";
               if(_loc3_ || Boolean(this))
               {
               }
            }
            §§goto(addr77);
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               _loc1_.document = this;
               if(_loc3_)
               {
               }
            }
            §§goto(addr77);
         }
         this.saleCountdownGroup = _loc1_;
         if(!_loc2_)
         {
            BindingManager.executeBindings(this,"saleCountdownGroup",this.saleCountdownGroup);
         }
         addr77:
         return _loc1_;
      }
      
      private function _CitySquareEventFailPopup_TimerBarComponent1_i() : TimerBarComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:TimerBarComponent = new TimerBarComponent();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.showBoostButton = false;
            if(_loc2_ || _loc3_)
            {
               _loc1_.revertFlow = true;
               if(_loc2_)
               {
                  _loc1_.width = 158;
                  if(!(_loc3_ && Boolean(_loc1_)))
                  {
                     _loc1_.showTimeInDays = true;
                     if(!(_loc3_ && Boolean(this)))
                     {
                        _loc1_.id = "progressBarComponent";
                        if(_loc2_)
                        {
                        }
                     }
                  }
                  §§goto(addr99);
               }
               addr93:
               BindingManager.executeBindings(this,"progressBarComponent",this.progressBarComponent);
               §§goto(addr99);
            }
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
                  _loc1_.document = this;
                  if(_loc2_)
                  {
                  }
                  §§goto(addr99);
               }
            }
         }
         this.progressBarComponent = _loc1_;
         if(_loc2_)
         {
            §§goto(addr93);
         }
         addr99:
         return _loc1_;
      }
      
      private function _CitySquareEventFailPopup_Group5_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
               _loc1_.mxmlContent = [this._CitySquareEventFailPopup_Group6_i(),this._CitySquareEventFailPopup_Group7_i(),this._CitySquareEventFailPopup_StickyNoteComponent2_c()];
               if(_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                  }
               }
               _loc1_.document = this;
            }
         }
         return _loc1_;
      }
      
      private function _CitySquareEventFailPopup_Group6_i() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!_loc2_)
         {
            _loc1_.horizontalCenter = 0;
            if(!_loc2_)
            {
               _loc1_.top = -36;
               if(_loc3_)
               {
                  _loc1_.mxmlContent = [this._CitySquareEventFailPopup_BriskImageDynaLib3_c(),this._CitySquareEventFailPopup_EventFailNoSaleContentComponent1_i(),this._CitySquareEventFailPopup_BriskMCDynaLib2_c(),this._CitySquareEventFailPopup_BriskMCDynaLib3_c()];
                  if(_loc2_ && Boolean(this))
                  {
                  }
                  addr82:
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                     addr87:
                     this.noSaleContentGroup = _loc1_;
                     if(_loc2_)
                     {
                     }
                  }
               }
               _loc1_.id = "noSaleContentGroup";
               if(!(_loc2_ && _loc2_))
               {
                  if(!_loc1_.document)
                  {
                     if(!(_loc2_ && _loc2_))
                     {
                        §§goto(addr82);
                     }
                  }
               }
               §§goto(addr87);
            }
            BindingManager.executeBindings(this,"noSaleContentGroup",this.noSaleContentGroup);
         }
         return _loc1_;
      }
      
      private function _CitySquareEventFailPopup_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaBmpSourceName = "quadrillepaper_welcomescreen";
            if(_loc2_)
            {
            }
            addr68:
            _loc1_.document = this;
            §§goto(addr71);
         }
         _loc1_.dynaLibName = "gui_popups_questPopup";
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.top = 100;
            if(!(_loc3_ && _loc3_))
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ && _loc3_)
                  {
                  }
               }
            }
            addr71:
            return _loc1_;
         }
         §§goto(addr68);
      }
      
      private function _CitySquareEventFailPopup_EventFailNoSaleContentComponent1_i() : EventFailNoSaleContentComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:EventFailNoSaleContentComponent = new EventFailNoSaleContentComponent();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.height = 230;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.width = 470;
               if(!_loc3_)
               {
                  _loc1_.top = 120;
                  if(_loc3_)
                  {
                  }
                  addr108:
                  this.noSaleContent = _loc1_;
                  if(!_loc3_)
                  {
                     addr113:
                     BindingManager.executeBindings(this,"noSaleContent",this.noSaleContent);
                  }
               }
               _loc1_.horizontalCenter = 0;
               if(!(_loc3_ && Boolean(this)))
               {
                  _loc1_.verticalCenter = 60;
                  if(_loc2_ || _loc3_)
                  {
                     _loc1_.id = "noSaleContent";
                     if(!(_loc3_ && _loc2_))
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc2_ || _loc2_)
                           {
                           }
                        }
                        §§goto(addr108);
                     }
                     §§goto(addr113);
                  }
               }
               _loc1_.document = this;
               if(_loc2_ || _loc3_)
               {
                  §§goto(addr108);
               }
               §§goto(addr113);
            }
         }
         return _loc1_;
      }
      
      private function _CitySquareEventFailPopup_BriskMCDynaLib2_c() : BriskMCDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskMCDynaLib = new BriskMCDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(!_loc3_)
            {
               _loc1_.dynaMCSourceName = "stickytape_left";
               if(!_loc3_)
               {
                  _loc1_.left = -2;
                  if(_loc2_)
                  {
                     _loc1_.height = 130;
                     if(_loc3_)
                     {
                     }
                     _loc1_.verticalCenter = 36;
                     addr51:
                     if(!(_loc3_ && Boolean(this)))
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc2_ || Boolean(_loc1_))
                           {
                           }
                        }
                     }
                     §§goto(addr81);
                  }
               }
               §§goto(addr78);
            }
         }
         _loc1_.width = 22;
         if(!_loc3_)
         {
            §§goto(addr51);
         }
         addr78:
         _loc1_.document = this;
         addr81:
         return _loc1_;
      }
      
      private function _CitySquareEventFailPopup_BriskMCDynaLib3_c() : BriskMCDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskMCDynaLib = new BriskMCDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc3_)
            {
               _loc1_.dynaMCSourceName = "stickytape_right";
               if(!(_loc2_ && Boolean(this)))
               {
                  _loc1_.verticalCenter = 36;
                  if(_loc2_)
                  {
                  }
                  §§goto(addr57);
               }
            }
            _loc1_.right = -2;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               §§goto(addr57);
            }
            §§goto(addr94);
         }
         _loc1_.width = 22;
         if(!(_loc2_ && _loc2_))
         {
            if(!_loc1_.document)
            {
               if(_loc3_ || _loc2_)
               {
                  addr94:
                  _loc1_.document = this;
                  §§goto(addr57);
               }
            }
         }
         addr57:
         _loc1_.height = 130;
         if(_loc2_ && _loc2_)
         {
         }
         return _loc1_;
      }
      
      private function _CitySquareEventFailPopup_Group7_i() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.horizontalCenter = 0;
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.top = 80;
               if(_loc3_)
               {
               }
               addr81:
               _loc1_.document = this;
               if(!(_loc3_ && Boolean(this)))
               {
                  addr91:
                  this.saleContentGroup = _loc1_;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr102);
               }
            }
            _loc1_.mxmlContent = [this._CitySquareEventFailPopup_BriskImageDynaLib4_c(),this._CitySquareEventFailPopup_EventFailSaleContentComponent1_i(),this._CitySquareEventFailPopup_BriskMCDynaLib4_c(),this._CitySquareEventFailPopup_BriskMCDynaLib5_c()];
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.id = "saleContentGroup";
               if(_loc3_)
               {
               }
               §§goto(addr102);
            }
            if(!_loc1_.document)
            {
               if(!_loc3_)
               {
                  §§goto(addr81);
               }
               addr102:
               return _loc1_;
            }
            §§goto(addr91);
         }
         BindingManager.executeBindings(this,"saleContentGroup",this.saleContentGroup);
         §§goto(addr91);
      }
      
      private function _CitySquareEventFailPopup_BriskImageDynaLib4_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_popup_citysquare_general";
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.dynaBmpSourceName = "bluepost_upselling";
               if(_loc2_ || Boolean(_loc1_))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_ || _loc3_)
                     {
                     }
                  }
               }
            }
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      private function _CitySquareEventFailPopup_EventFailSaleContentComponent1_i() : EventFailSaleContentComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:EventFailSaleContentComponent = new EventFailSaleContentComponent();
         if(_loc2_)
         {
            _loc1_.height = 230;
            if(_loc2_)
            {
               _loc1_.width = 470;
               if(_loc2_ || _loc2_)
               {
                  _loc1_.horizontalCenter = 0;
                  if(_loc3_)
                  {
                  }
                  addr56:
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                        _loc1_.document = this;
                        if(_loc2_)
                        {
                        }
                        §§goto(addr89);
                     }
                  }
                  this.saleContent = _loc1_;
                  if(_loc3_ && _loc2_)
                  {
                  }
                  §§goto(addr89);
               }
            }
            §§goto(addr83);
         }
         _loc1_.verticalCenter = 0;
         if(_loc2_)
         {
            _loc1_.id = "saleContent";
            if(!_loc3_)
            {
               §§goto(addr56);
            }
            addr83:
            BindingManager.executeBindings(this,"saleContent",this.saleContent);
            §§goto(addr89);
         }
         addr89:
         return _loc1_;
      }
      
      private function _CitySquareEventFailPopup_BriskMCDynaLib4_c() : BriskMCDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskMCDynaLib = new BriskMCDynaLib();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc2_)
            {
               _loc1_.dynaMCSourceName = "stickytape_left";
               if(_loc2_)
               {
                  _loc1_.left = -2;
                  if(_loc3_ && Boolean(this))
                  {
                  }
                  addr56:
                  _loc1_.width = 22;
                  if(!_loc3_)
                  {
                     _loc1_.verticalCenter = 1;
                     if(_loc2_ || _loc2_)
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc3_ && Boolean(_loc1_))
                           {
                           }
                        }
                     }
                     addr88:
                     _loc1_.document = this;
                  }
               }
            }
            return _loc1_;
         }
         _loc1_.height = 130;
         if(!_loc3_)
         {
            §§goto(addr56);
         }
         §§goto(addr88);
      }
      
      private function _CitySquareEventFailPopup_BriskMCDynaLib5_c() : BriskMCDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskMCDynaLib = new BriskMCDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(!_loc3_)
            {
               _loc1_.dynaMCSourceName = "stickytape_right";
               if(!_loc3_)
               {
                  _loc1_.verticalCenter = 0;
                  if(!(_loc3_ && Boolean(this)))
                  {
                     _loc1_.right = -2;
                     if(_loc3_ && Boolean(_loc1_))
                     {
                     }
                  }
               }
               §§goto(addr83);
            }
            §§goto(addr73);
         }
         _loc1_.height = 130;
         if(_loc2_ || _loc3_)
         {
            addr73:
            _loc1_.width = 22;
            if(!(_loc3_ && _loc2_))
            {
               §§goto(addr83);
            }
            addr83:
            if(!_loc1_.document)
            {
               if(!_loc3_)
               {
                  addr88:
                  _loc1_.document = this;
               }
            }
            return _loc1_;
         }
         §§goto(addr88);
      }
      
      private function _CitySquareEventFailPopup_StickyNoteComponent2_c() : StickyNoteComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:StickyNoteComponent = new StickyNoteComponent();
         if(!_loc3_)
         {
            _loc1_.height = 100;
            if(!_loc3_)
            {
               _loc1_.percentWidth = 100;
               if(_loc2_)
               {
                  _loc1_.mxmlContentFactory = new DeferredInstanceFromFunction(this._CitySquareEventFailPopup_Array11_c);
                  if(_loc3_)
                  {
                  }
                  §§goto(addr52);
               }
            }
         }
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               _loc1_.document = this;
            }
         }
         addr52:
         return _loc1_;
      }
      
      private function _CitySquareEventFailPopup_Array11_c() : Array
      {
         return [this._CitySquareEventFailPopup_StepMarkerBarComponent1_i()];
      }
      
      private function _CitySquareEventFailPopup_StepMarkerBarComponent1_i() : StepMarkerBarComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:StepMarkerBarComponent = new StepMarkerBarComponent();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 88;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.horizontalCenter = 0;
               if(!_loc3_)
               {
                  _loc1_.verticalCenter = 0;
                  if(_loc2_)
                  {
                  }
                  addr73:
                  _loc1_.document = this;
                  if(_loc2_)
                  {
                     addr78:
                     this.challengeProgress = _loc1_;
                     if(_loc3_)
                     {
                     }
                     §§goto(addr89);
                  }
               }
            }
            _loc1_.addMouseListener = false;
            if(!_loc3_)
            {
               _loc1_.id = "challengeProgress";
               if(!_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_ || Boolean(_loc1_))
                     {
                     }
                     addr89:
                     return _loc1_;
                  }
               }
               §§goto(addr78);
            }
            §§goto(addr73);
         }
         BindingManager.executeBindings(this,"challengeProgress",this.challengeProgress);
         §§goto(addr78);
      }
      
      private function _CitySquareEventFailPopup_Group8_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.mxmlContent = [this._CitySquareEventFailPopup_BriskImageDynaLib5_c(),this._CitySquareEventFailPopup_HGroup2_c(),this._CitySquareEventFailPopup_BriskImageDynaLib6_i()];
            if(_loc3_)
            {
            }
            §§goto(addr48);
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               §§goto(addr48);
            }
         }
         addr48:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _CitySquareEventFailPopup_BriskImageDynaLib5_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_popup_citysquare_general";
            if(_loc2_ || Boolean(this))
            {
               _loc1_.dynaBmpSourceName = "bubble_large";
               if(!_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                  }
               }
            }
            §§goto(addr49);
         }
         _loc1_.document = this;
         addr49:
         return _loc1_;
      }
      
      private function _CitySquareEventFailPopup_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!_loc3_)
         {
            _loc1_.verticalAlign = "middle";
            if(!_loc3_)
            {
               _loc1_.horizontalAlign = "center";
               if(_loc2_)
               {
                  _loc1_.width = 720;
                  if(_loc3_ && _loc3_)
                  {
                  }
                  addr73:
                  _loc1_.mxmlContent = [this._CitySquareEventFailPopup_LocaLabel2_i()];
                  if(_loc3_)
                  {
                  }
               }
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                     addr85:
                     _loc1_.document = this;
                  }
               }
            }
            return _loc1_;
         }
         _loc1_.height = 65;
         if(_loc2_)
         {
            _loc1_.paddingTop = 8;
            if(_loc2_ || _loc2_)
            {
               _loc1_.horizontalCenter = 0;
               if(_loc2_)
               {
               }
               §§goto(addr85);
            }
         }
         §§goto(addr73);
      }
      
      private function _CitySquareEventFailPopup_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc2_)
         {
            _loc1_.styleName = "avatarText";
            if(!_loc2_)
            {
               _loc1_.percentWidth = 90;
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.id = "flavourText";
                  if(!_loc2_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_)
                        {
                        }
                     }
                     addr64:
                     this.flavourText = _loc1_;
                     if(_loc2_ && _loc3_)
                     {
                     }
                  }
               }
               addr74:
               BindingManager.executeBindings(this,"flavourText",this.flavourText);
            }
            _loc1_.document = this;
            if(_loc3_)
            {
               §§goto(addr64);
            }
            §§goto(addr74);
         }
         return _loc1_;
      }
      
      private function _CitySquareEventFailPopup_BriskImageDynaLib6_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || _loc2_)
         {
            _loc1_.dynaBmpSourceName = "quest_bubble_icon_info";
            if(_loc2_ && Boolean(this))
            {
            }
            §§goto(addr52);
         }
         _loc1_.dynaLibName = "gui_popups_questPopup";
         if(_loc3_ || _loc3_)
         {
            addr52:
            _loc1_.top = -10;
            if(_loc3_ || Boolean(this))
            {
               _loc1_.id = "infoIcon";
               if(_loc3_)
               {
                  addr74:
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                        _loc1_.document = this;
                        if(_loc2_)
                        {
                        }
                     }
                     addr89:
                     BindingManager.executeBindings(this,"infoIcon",this.infoIcon);
                  }
               }
               §§goto(addr95);
            }
            this.infoIcon = _loc1_;
            if(!_loc2_)
            {
               §§goto(addr89);
            }
            addr95:
            return _loc1_;
         }
         §§goto(addr74);
      }
      
      public function ___CitySquareEventFailPopup_PaperPopupWindow1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this.handleCreationComplete();
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get challengeProgress() : StepMarkerBarComponent
      {
         return this._1577357232challengeProgress;
      }
      
      public function set challengeProgress(param1:StepMarkerBarComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1577357232challengeProgress;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
               addr55:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"challengeProgress",_loc2_,param1));
            }
            §§goto(addr63);
         }
         this._1577357232challengeProgress = param1;
         if(!(_loc3_ && _loc3_))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!_loc3_)
               {
                  §§goto(addr55);
               }
            }
         }
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get flavourText() : LocaLabel
      {
         return this._800887486flavourText;
      }
      
      public function set flavourText(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._800887486flavourText;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr63);
         }
         this._800887486flavourText = param1;
         if(_loc4_ || Boolean(param1))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_)
               {
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"flavourText",_loc2_,param1));
               }
            }
         }
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get infoIcon() : BriskImageDynaLib
      {
         return this._177606215infoIcon;
      }
      
      public function set infoIcon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._177606215infoIcon;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(param1)))
               {
                  this._177606215infoIcon = param1;
                  if(_loc3_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr62);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"infoIcon",_loc2_,param1));
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get noSaleContent() : EventFailNoSaleContentComponent
      {
         return this._856513103noSaleContent;
      }
      
      public function set noSaleContent(param1:EventFailNoSaleContentComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._856513103noSaleContent;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._856513103noSaleContent = param1;
                  if(_loc3_ || _loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"noSaleContent",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get noSaleContentGroup() : Group
      {
         return this._1007961934noSaleContentGroup;
      }
      
      public function set noSaleContentGroup(param1:Group) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1007961934noSaleContentGroup;
         if(_loc4_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._1007961934noSaleContentGroup = param1;
                  if(_loc3_)
                  {
                  }
                  addr55:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"noSaleContentGroup",_loc2_,param1));
               }
            }
            §§goto(addr63);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_)
            {
               §§goto(addr55);
            }
         }
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get polaroidImage() : BriskImageDynaLib
      {
         return this._2112922897polaroidImage;
      }
      
      public function set polaroidImage(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._2112922897polaroidImage;
         if(!(_loc3_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._2112922897polaroidImage = param1;
                  if(_loc3_)
                  {
                  }
               }
               addr55:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"polaroidImage",_loc2_,param1));
            }
            §§goto(addr63);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc3_)
            {
               §§goto(addr55);
            }
         }
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get polaroidLabel() : LocaLabel
      {
         return this._2110508920polaroidLabel;
      }
      
      public function set polaroidLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._2110508920polaroidLabel;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
               addr36:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"polaroidLabel",_loc2_,param1));
                  }
               }
            }
            §§goto(addr50);
         }
         this._2110508920polaroidLabel = param1;
         if(!_loc4_)
         {
            §§goto(addr36);
         }
         addr50:
      }
      
      [Bindable(event="propertyChange")]
      public function get progressBarComponent() : TimerBarComponent
      {
         return this._1903419639progressBarComponent;
      }
      
      public function set progressBarComponent(param1:TimerBarComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1903419639progressBarComponent;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr68);
         }
         this._1903419639progressBarComponent = param1;
         if(_loc4_ || _loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_ || _loc3_)
               {
               }
            }
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"progressBarComponent",_loc2_,param1));
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get saleContent() : EventFailSaleContentComponent
      {
         return this._1758101966saleContent;
      }
      
      public function set saleContent(param1:EventFailSaleContentComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1758101966saleContent;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(param1))
               {
                  this._1758101966saleContent = param1;
                  if(!_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_)
                        {
                        }
                     }
                  }
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"saleContent",_loc2_,param1));
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get saleContentGroup() : Group
      {
         return this._33974419saleContentGroup;
      }
      
      public function set saleContentGroup(param1:Group) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._33974419saleContentGroup;
         if(_loc4_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || _loc3_)
               {
                  this._33974419saleContentGroup = param1;
                  if(!(_loc3_ && Boolean(param1)))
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
            §§goto(addr73);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"saleContentGroup",_loc2_,param1));
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get saleCountdownGroup() : Group
      {
         return this._2127489781saleCountdownGroup;
      }
      
      public function set saleCountdownGroup(param1:Group) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._2127489781saleCountdownGroup;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(this)))
               {
                  this._2127489781saleCountdownGroup = param1;
                  if(_loc3_ || Boolean(_loc2_))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ && Boolean(this))
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr72);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"saleCountdownGroup",_loc2_,param1));
         addr72:
      }
   }
}

