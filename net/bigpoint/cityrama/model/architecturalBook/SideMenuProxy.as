package net.bigpoint.cityrama.model.architecturalBook
{
   import flash.events.Event;
   import mx.collections.ArrayList;
   import mx.resources.ResourceManager;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.model.architecturalBook.vo.SideMenueArchCategoryVO;
   import net.bigpoint.cityrama.model.featuredEvent.FeaturedEventProxy;
   import net.bigpoint.services.fileRuntimeLoadService.FileRuntimeLoadServiceDynamic;
   import org.puremvc.as3.interfaces.IProxy;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class SideMenuProxy extends Proxy implements IProxy
   {
      public static const NAME:String = "SideMenuProxy";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!(_loc1_ && SideMenuProxy))
      {
         NAME = "SideMenuProxy";
      }
      
      private var _entriesAvailable:Boolean;
      
      private var _fld:FileRuntimeLoadServiceDynamic;
      
      private var _fEP:FeaturedEventProxy;
      
      public function SideMenuProxy()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            super(NAME,new ArrayList());
         }
      }
      
      private function loadAssets() : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc1_:Array = ["gui_popups_paperPopup"];
         var _loc2_:String = "sideMenueNotification";
         if(_loc4_)
         {
            this._fld = FileRuntimeLoadServiceDynamic.getInstance();
            if(_loc3_ && _loc3_)
            {
            }
            §§goto(addr56);
         }
         §§push(this._fld);
         if(!_loc3_)
         {
            if(!§§pop().libAllReadyLoaded("gui_popups_paperPopup"))
            {
               if(!_loc3_)
               {
                  addr56:
                  §§push(this._fld);
                  if(_loc4_)
                  {
                     §§pop().addEventListener(_loc2_,this.createEntries);
                     §§goto(addr76);
                  }
                  §§pop().checkSWFArrayLoaded(_loc1_,_loc2_);
                  §§goto(addr76);
               }
            }
            addr76:
            if(_loc4_ || _loc3_)
            {
               §§push(this._fld);
            }
            return;
         }
         §§goto(addr56);
      }
      
      override public function onRegister() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc2_)
         {
            super.onRegister();
            if(_loc2_)
            {
            }
            §§goto(addr47);
         }
         this._fld = FileRuntimeLoadServiceDynamic.getInstance();
         if(_loc1_)
         {
            this._entriesAvailable = false;
            if(!(_loc2_ && _loc2_))
            {
               §§goto(addr47);
            }
         }
         addr47:
         this.loadAssets();
      }
      
      private function get featuredEventProxy() : FeaturedEventProxy
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc2_)
         {
            §§push(this._fEP);
            if(!(_loc1_ && Boolean(this)))
            {
               if(§§pop() == null)
               {
                  if(!_loc1_)
                  {
                     this._fEP = FeaturedEventProxy(facade.retrieveProxy(FeaturedEventProxy.NAME));
                  }
               }
            }
            §§goto(addr51);
         }
         addr51:
         this._fEP;
         return §§pop();
      }
      
      private function createEntries(param1:Event) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:SideMenueArchCategoryVO = null;
         if(!_loc4_)
         {
            this._entriesAvailable = true;
            if(_loc4_)
            {
            }
            addr29:
            _loc2_ = new SideMenueArchCategoryVO();
            if(_loc3_ || Boolean(param1))
            {
               _loc2_.visual = this._fld.getBitmap("gui_popups_paperPopup","layer_categories_bg1");
               if(_loc3_ || _loc3_)
               {
                  _loc2_.visualActive = this._fld.getBitmap("gui_popups_paperPopup","layer_categories_bg1_highlight");
                  if(!_loc4_)
                  {
                     _loc2_.visualIcon = this._fld.getBitmap("gui_popups_paperPopup","layer_categories_1_residential");
                     if(!_loc4_)
                     {
                        _loc2_.selectionRing = this._fld.getBitmap("gui_popups_paperPopup","layer_categories_highlight");
                        if(!_loc4_)
                        {
                           _loc2_.type = BlueprintGroupConstants.BLUEPRINT_RESIDENTIAL;
                           if(_loc4_ && Boolean(_loc2_))
                           {
                           }
                        }
                     }
                  }
                  addr114:
                  _loc2_ = new SideMenueArchCategoryVO();
                  if(_loc3_)
                  {
                     _loc2_.visual = this._fld.getBitmap("gui_popups_paperPopup","layer_categories_bg2");
                     if(!_loc4_)
                     {
                        _loc2_.visualActive = this._fld.getBitmap("gui_popups_paperPopup","layer_categories_bg2_highlight");
                        if(_loc3_ || Boolean(_loc2_))
                        {
                           _loc2_.visualIcon = this._fld.getBitmap("gui_popups_paperPopup","layer_categories_2_produktion");
                           if(_loc3_)
                           {
                              _loc2_.selectionRing = this._fld.getBitmap("gui_popups_paperPopup","layer_categories_highlight");
                              if(_loc3_)
                              {
                              }
                           }
                           _loc2_.type = BlueprintGroupConstants.BLUEPRINT_PRODUCTION;
                           if(_loc3_)
                           {
                           }
                        }
                     }
                     _loc2_.tooltip = ResourceManager.getInstance().getString(String("rcl.tooltips.architecturalBook"),String("rcl.tooltips.architecturalBook.category.production"));
                     if(_loc3_ || Boolean(this))
                     {
                        this.entries.addItem(_loc2_);
                     }
                  }
                  _loc2_ = new SideMenueArchCategoryVO();
                  if(_loc3_)
                  {
                     _loc2_.visual = this._fld.getBitmap("gui_popups_paperPopup","layer_categories_bg3");
                     if(_loc3_)
                     {
                        _loc2_.visualActive = this._fld.getBitmap("gui_popups_paperPopup","layer_categories_bg3_highlight");
                        if(_loc3_ || Boolean(_loc2_))
                        {
                        }
                        addr241:
                        _loc2_.type = BlueprintGroupConstants.BLUEPRINT_SHOP;
                        if(!_loc4_)
                        {
                           addr247:
                           _loc2_.tooltip = ResourceManager.getInstance().getString(String("rcl.tooltips.architecturalBook"),String("rcl.tooltips.architecturalBook.category.shops"));
                           if(_loc3_ || Boolean(param1))
                           {
                           }
                        }
                        addr269:
                        _loc2_ = new SideMenueArchCategoryVO();
                        if(_loc3_ || Boolean(param1))
                        {
                           _loc2_.visual = this._fld.getBitmap("gui_popups_paperPopup","layer_categories_bg1");
                           if(_loc3_ || Boolean(this))
                           {
                              _loc2_.visualActive = this._fld.getBitmap("gui_popups_paperPopup","layer_categories_bg1_highlight");
                              if(_loc3_ || Boolean(_loc2_))
                              {
                                 _loc2_.visualIcon = this._fld.getBitmap("gui_popups_paperPopup","layer_categories_4_powerplants");
                                 if(_loc4_ && Boolean(param1))
                                 {
                                 }
                              }
                              addr367:
                              this.entries.addItem(_loc2_);
                           }
                           _loc2_.selectionRing = this._fld.getBitmap("gui_popups_paperPopup","layer_categories_highlight");
                           if(!(_loc4_ && Boolean(this)))
                           {
                              _loc2_.type = BlueprintGroupConstants.BLUEPRINT_POWERPLANT;
                              if(!_loc4_)
                              {
                                 _loc2_.tooltip = ResourceManager.getInstance().getString(String("rcl.tooltips.architecturalBook"),String("rcl.tooltips.architecturalBook.category.powerplants"));
                                 if(_loc3_ || Boolean(param1))
                                 {
                                 }
                              }
                           }
                           §§goto(addr367);
                        }
                        _loc2_ = new SideMenueArchCategoryVO();
                        if(_loc3_ || Boolean(this))
                        {
                           _loc2_.visual = this._fld.getBitmap("gui_popups_paperPopup","layer_categories_bg2");
                           if(_loc4_)
                           {
                           }
                           addr434:
                           _loc2_.tooltip = ResourceManager.getInstance().getString(String("rcl.tooltips.architecturalBook"),String("rcl.tooltips.architecturalBook.category.decoration"));
                           if(_loc3_ || Boolean(_loc2_))
                           {
                              addr452:
                              this.entries.addItem(_loc2_);
                           }
                           _loc2_ = new SideMenueArchCategoryVO();
                           if(!_loc4_)
                           {
                              _loc2_.visual = this._fld.getBitmap("gui_popups_paperPopup","layer_categories_bg3");
                              if(_loc3_)
                              {
                                 _loc2_.visualActive = this._fld.getBitmap("gui_popups_paperPopup","layer_categories_bg3_highlight");
                                 if(!(_loc4_ && Boolean(param1)))
                                 {
                                    _loc2_.visualIcon = this._fld.getBitmap("gui_popups_paperPopup","layer_categories_6_street");
                                    if(_loc3_)
                                    {
                                    }
                                    addr514:
                                    _loc2_.tooltip = ResourceManager.getInstance().getString(String("rcl.tooltips.architecturalBook"),String("rcl.tooltips.architecturalBook.category.streets"));
                                    if(_loc4_)
                                    {
                                    }
                                 }
                                 _loc2_.selectionRing = this._fld.getBitmap("gui_popups_paperPopup","layer_categories_highlight");
                                 if(_loc3_ || Boolean(_loc2_))
                                 {
                                    _loc2_.type = BlueprintGroupConstants.BLUEPRINT_GROUNDS;
                                    if(_loc4_)
                                    {
                                    }
                                 }
                                 §§goto(addr514);
                              }
                              addr531:
                              _loc2_ = new SideMenueArchCategoryVO();
                              if(_loc3_ || Boolean(_loc2_))
                              {
                                 _loc2_.visual = this._fld.getBitmap("gui_popups_paperPopup","layer_categories_bg3");
                                 if(_loc3_)
                                 {
                                    _loc2_.visualActive = this._fld.getBitmap("gui_popups_paperPopup","layer_categories_bg3_highlight");
                                    if(_loc3_ || Boolean(this))
                                    {
                                       _loc2_.visualIcon = this._fld.getBitmap("gui_popups_paperPopup","layer_categories_7_special");
                                       if(_loc4_)
                                       {
                                       }
                                    }
                                    addr614:
                                    this.entries.addItem(_loc2_);
                                    if(_loc4_ && Boolean(_loc2_))
                                    {
                                    }
                                    §§goto(addr629);
                                 }
                                 §§goto(addr625);
                              }
                              _loc2_.selectionRing = this._fld.getBitmap("gui_popups_paperPopup","layer_categories_highlight");
                              if(!_loc4_)
                              {
                                 _loc2_.type = BlueprintGroupConstants.BLUEPRINT_SPECIAL;
                                 if(_loc4_ && Boolean(this))
                                 {
                                 }
                                 addr625:
                                 facade.sendNotification(ApplicationNotificationConstants.ARCHITECT_SIDE_ENTRIES_AVAILABLE);
                                 addr629:
                                 return;
                              }
                              _loc2_.tooltip = ResourceManager.getInstance().getString(String("rcl.tooltips.architecturalBook"),String("rcl.tooltips.architecturalBook.category.special"));
                              if(_loc3_)
                              {
                              }
                              §§goto(addr614);
                           }
                           this.entries.addItem(_loc2_);
                           §§goto(addr531);
                        }
                        _loc2_.visualActive = this._fld.getBitmap("gui_popups_paperPopup","layer_categories_bg2_highlight");
                        if(!(_loc4_ && Boolean(param1)))
                        {
                           _loc2_.visualIcon = this._fld.getBitmap("gui_popups_paperPopup","layer_categories_5_decoration");
                           if(_loc4_ && _loc3_)
                           {
                           }
                           §§goto(addr452);
                        }
                        _loc2_.selectionRing = this._fld.getBitmap("gui_popups_paperPopup","layer_categories_highlight");
                        if(_loc3_)
                        {
                           _loc2_.type = BlueprintGroupConstants.BLUEPRINT_DECORATION;
                           if(_loc4_)
                           {
                           }
                           §§goto(addr452);
                        }
                        §§goto(addr434);
                     }
                     addr265:
                     this.entries.addItem(_loc2_);
                     §§goto(addr269);
                  }
                  _loc2_.visualIcon = this._fld.getBitmap("gui_popups_paperPopup","layer_categories_3_need");
                  if(!(_loc4_ && Boolean(this)))
                  {
                     _loc2_.selectionRing = this._fld.getBitmap("gui_popups_paperPopup","layer_categories_highlight");
                     if(!_loc4_)
                     {
                        §§goto(addr241);
                     }
                     §§goto(addr247);
                  }
                  §§goto(addr265);
               }
               _loc2_.tooltip = ResourceManager.getInstance().getString(String("rcl.tooltips.architecturalBook"),String("rcl.tooltips.architecturalBook.category.residential"));
               if(_loc4_ && Boolean(_loc2_))
               {
               }
               §§goto(addr114);
            }
            this.entries.addItem(_loc2_);
            §§goto(addr114);
         }
         this._fld.removeEventListener("sideMenueNotification",this.createEntries);
         §§goto(addr29);
      }
      
      public function get currentEntries() : ArrayList
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         var _loc2_:SideMenueArchCategoryVO = null;
         var _loc1_:ArrayList = new ArrayList();
         var _loc3_:int = 0;
         for each(_loc2_ in this.entries.source)
         {
            if(!(_loc6_ && Boolean(_loc3_)))
            {
               _loc1_.addItem(_loc2_);
            }
         }
         return _loc1_ as ArrayList;
      }
      
      private function get entries() : ArrayList
      {
         return super.data as ArrayList;
      }
      
      public function getAllTypes() : Vector.<String>
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc1_:SideMenueArchCategoryVO = null;
         var _loc2_:Vector.<String> = new Vector.<String>();
         var _loc3_:int = 0;
         while(_loc3_ < this.entries.length)
         {
            _loc1_ = this.entries.getItemAt(_loc3_) as SideMenueArchCategoryVO;
            if(_loc4_ || Boolean(_loc2_))
            {
               if(_loc1_)
               {
                  if(_loc5_)
                  {
                  }
               }
               addr65:
               _loc3_++;
               continue;
            }
            _loc2_.push(_loc1_.type);
            if(!_loc4_)
            {
               continue;
            }
            §§goto(addr65);
         }
         return _loc2_;
      }
      
      public function getIndexByType(param1:String) : uint
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc2_:SideMenueArchCategoryVO = null;
         var _loc3_:* = 0;
         for(; _loc3_ < this.currentEntries.length; _loc3_ = §§pop())
         {
            _loc2_ = this.currentEntries.getItemAt(_loc3_) as SideMenueArchCategoryVO;
            if(!(_loc4_ && Boolean(param1)))
            {
               §§push(Boolean(_loc2_));
               if(_loc5_)
               {
                  if(§§pop())
                  {
                     if(_loc5_)
                     {
                        §§pop();
                        if(_loc5_)
                        {
                           §§push(_loc2_.type == param1);
                        }
                     }
                  }
               }
               if(§§pop())
               {
                  if(!(_loc4_ && Boolean(_loc2_)))
                  {
                     §§push(_loc3_);
                     if(!(_loc4_ && Boolean(_loc3_)))
                     {
                        return §§pop();
                     }
                  }
                  addr93:
                  §§push(uint(§§pop() + 1));
                  continue;
               }
            }
            §§push(_loc3_);
            if(!_loc5_)
            {
               continue;
            }
            §§goto(addr93);
         }
         return 0;
      }
      
      public function addNewIconAt(param1:Array) : void
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc2_:SideMenueArchCategoryVO = null;
         var _loc3_:int = 0;
         for each(_loc2_ in this.entries.source)
         {
            if(_loc6_)
            {
               §§push(_loc2_);
               §§push(param1.indexOf(_loc2_.type) == -1);
               if(!(_loc5_ && Boolean(_loc3_)))
               {
                  §§push(!§§pop());
               }
               §§pop().isNew = §§pop();
            }
         }
      }
   }
}

