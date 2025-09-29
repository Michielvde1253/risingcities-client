package net.bigpoint.cityrama.model.friends
{
   import flash.events.Event;
   import mx.collections.ArrayList;
   import mx.resources.ResourceManager;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.model.architecturalBook.vo.ImageValueVO;
   import net.bigpoint.cityrama.model.architecturalBook.vo.PaperPopUpCenterDetailsVO;
   import net.bigpoint.cityrama.model.architecturalBook.vo.SideMenueArchCategoryVO;
   import net.bigpoint.services.fileRuntimeLoadService.FileRuntimeLoadServiceDynamic;
   import org.puremvc.as3.interfaces.IProxy;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class SideMenuFriendBookProxy extends Proxy implements IProxy
   {
      public static const NAME:String = "SideMenuFriendBookProxy";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_)
      {
         NAME = "SideMenuFriendBookProxy";
      }
      
      private var _entriesAvailable:Boolean;
      
      private var _fld:FileRuntimeLoadServiceDynamic;
      
      public function SideMenuFriendBookProxy()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            super(NAME,new ArrayList());
            if(_loc2_)
            {
            }
            §§goto(addr47);
         }
         this._fld = FileRuntimeLoadServiceDynamic.getInstance();
         if(!(_loc2_ && _loc1_))
         {
            this._entriesAvailable = false;
            if(!_loc2_)
            {
               this.loadAssets();
            }
         }
         addr47:
      }
      
      private function loadAssets() : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc1_:Array = ["gui_popups_FriendBook","gui_popups_paperPopup"];
         var _loc2_:String = "sideMenueFriendBookNotification";
         if(!_loc4_)
         {
            this._fld = FileRuntimeLoadServiceDynamic.getInstance();
            if(_loc3_ || Boolean(this))
            {
               §§push(this._fld);
               if(!(_loc4_ && Boolean(this)))
               {
                  §§push("gui_popups_paperPopup");
                  if(_loc3_)
                  {
                     §§push(§§pop().libAllReadyLoaded(§§pop()));
                     if(!(_loc4_ && _loc3_))
                     {
                        §§push(!§§pop());
                        if(!_loc4_)
                        {
                           if(!§§pop())
                           {
                              if(_loc4_)
                              {
                              }
                           }
                        }
                        §§pop();
                        if(_loc4_)
                        {
                        }
                        §§goto(addr109);
                     }
                     §§goto(addr91);
                  }
                  addr75:
                  §§push(§§pop().libAllReadyLoaded(§§pop()));
                  if(_loc3_ || _loc3_)
                  {
                     §§push(!§§pop());
                  }
                  addr91:
                  if(§§pop())
                  {
                     if(!_loc4_)
                     {
                        §§push(this._fld);
                        if(_loc4_)
                        {
                        }
                        addr106:
                        §§pop().checkSWFArrayLoaded(_loc1_,_loc2_);
                     }
                  }
                  §§goto(addr109);
               }
               §§pop().addEventListener(_loc2_,this.createEntries);
               if(_loc3_)
               {
               }
               addr109:
               return;
            }
            §§push(this._fld);
            if(!_loc4_)
            {
               §§goto(addr75);
               §§push("gui_popups_paperPopup");
            }
         }
         §§goto(addr106);
         §§push(this._fld);
      }
      
      private function createEntries(param1:Event) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:SideMenueArchCategoryVO = null;
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            this._entriesAvailable = true;
            if(_loc4_ || Boolean(_loc2_))
            {
            }
            addr40:
            _loc2_ = new SideMenueArchCategoryVO();
            if(_loc4_)
            {
               _loc2_.visual = this._fld.getBitmap("gui_popups_paperPopup","layer_categories_bg1");
               if(!(_loc3_ && Boolean(param1)))
               {
                  _loc2_.visualActive = this._fld.getBitmap("gui_popups_paperPopup","layer_categories_bg1_highlight");
                  if(_loc3_)
                  {
                  }
                  addr83:
                  _loc2_.selectionRing = this._fld.getBitmap("gui_popups_paperPopup","layer_categories_highlight");
                  if(_loc3_)
                  {
                  }
                  addr127:
                  _loc2_ = new SideMenueArchCategoryVO();
                  if(!_loc3_)
                  {
                     _loc2_.visual = this._fld.getBitmap("gui_popups_paperPopup","layer_categories_bg2");
                     if(_loc4_)
                     {
                     }
                     §§goto(addr225);
                  }
                  _loc2_.visualActive = this._fld.getBitmap("gui_popups_paperPopup","layer_categories_bg2_highlight");
                  if(_loc4_ || Boolean(_loc2_))
                  {
                     _loc2_.visualIcon = this._fld.getBitmap("gui_popups_FriendBook","categorie_icon_pending");
                     if(_loc4_ || Boolean(_loc2_))
                     {
                        _loc2_.selectionRing = this._fld.getBitmap("gui_popups_paperPopup","layer_categories_highlight");
                        if(_loc3_ && Boolean(_loc2_))
                        {
                        }
                        addr210:
                        this.entries.addItem(_loc2_);
                        if(_loc3_ && Boolean(_loc2_))
                        {
                        }
                        §§goto(addr225);
                     }
                     facade.sendNotification(ApplicationNotificationConstants.FRIENDBOOK_SIDE_ENTRIES_AVAILABLE);
                     §§goto(addr225);
                  }
                  _loc2_.type = FriendBookConstants.PENDING_FRIENDS_OVERVIEW;
                  if(_loc4_)
                  {
                     _loc2_.tooltip = ResourceManager.getInstance().getString(String("rcl.tooltips.friendlist"),String("rcl.tooltips.friendlist.side.pending"));
                     if(_loc3_)
                     {
                     }
                     addr225:
                     return;
                  }
                  §§goto(addr210);
               }
               addr92:
               _loc2_.type = FriendBookConstants.FRIENDS_OVERVIEW;
               if(_loc4_)
               {
                  _loc2_.tooltip = ResourceManager.getInstance().getString(String("rcl.tooltips.friendlist"),String("rcl.tooltips.friendlist.side.all"));
                  if(_loc3_ && _loc3_)
                  {
                  }
                  §§goto(addr127);
               }
               this.entries.addItem(_loc2_);
               §§goto(addr127);
            }
            _loc2_.visualIcon = this._fld.getBitmap("gui_popups_FriendBook","categorie_icon_friends");
            if(!(_loc3_ && _loc3_))
            {
               §§goto(addr83);
            }
            §§goto(addr92);
         }
         this._fld.removeEventListener("sideMenueNotification",this.createEntries);
         §§goto(addr40);
      }
      
      public function detailCenterData() : ArrayList
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc1_:ArrayList = new ArrayList();
         var _loc2_:PaperPopUpCenterDetailsVO = new PaperPopUpCenterDetailsVO();
         if(_loc4_ || Boolean(_loc1_))
         {
            _loc2_.visualBluePrintBg = this._fld.getBitmap("gui_popups_paperPopup","architect_blueprint_big");
            if(!_loc3_)
            {
               _loc2_.visualBuilding = this._fld.getBitmap("gui_popups_paperPopup","layer_icon_architect");
               if(!_loc3_)
               {
                  _loc2_.rakeState = this._fld.getBitmap("gui_popups_paperPopup","checkmark_green");
                  if(_loc4_ || Boolean(_loc2_))
                  {
                  }
                  §§goto(addr85);
               }
            }
         }
         _loc2_.enableBuyButton = false;
         if(_loc4_ || Boolean(_loc2_))
         {
            §§goto(addr85);
         }
         addr85:
         _loc1_.addItem(_loc2_);
         return _loc1_;
      }
      
      public function get entries() : ArrayList
      {
         return super.data as ArrayList;
      }
      
      public function get entriesAvailable() : Boolean
      {
         return this._entriesAvailable;
      }
      
      public function detailCostsData() : ArrayList
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc1_:ArrayList = new ArrayList();
         var _loc2_:ImageValueVO = new ImageValueVO();
         if(!_loc4_)
         {
            _loc2_.visual = this._fld.getBitmap("gui_infield_gui_mainmenue","ui_mainbar_icon_cc");
            if(!(_loc4_ && Boolean(this)))
            {
               _loc2_.textLabel = "120.000";
               if(_loc3_ || Boolean(_loc2_))
               {
               }
               §§goto(addr70);
            }
         }
         _loc2_.visualOK = this._fld.getBitmap("gui_popups_paperPopup","layer_close");
         if(_loc3_)
         {
            §§goto(addr70);
         }
         addr70:
         _loc2_.valueColor = 5726299;
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.addItem(_loc2_);
         }
         return _loc1_;
      }
      
      public function detailEffectsData() : ArrayList
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc1_:ArrayList = new ArrayList();
         var _loc2_:ImageValueVO = new ImageValueVO();
         if(!(_loc4_ && Boolean(this)))
         {
            _loc2_.visual = this._fld.getBitmap("gui_infield_gui_mainmenue","ui_mainbar_icon_energy");
            if(_loc3_)
            {
               _loc2_.textLabel = "-10";
               if(!(_loc4_ && Boolean(this)))
               {
                  _loc2_.valueColor = 5726299;
                  if(_loc3_ || Boolean(_loc2_))
                  {
                  }
                  §§goto(addr95);
               }
               _loc1_.addItem(_loc2_);
               if(_loc3_)
               {
               }
            }
            addr90:
            _loc2_.textLabel = "-20";
            if(!_loc4_)
            {
               §§goto(addr95);
            }
            §§goto(addr105);
         }
         _loc2_.visual = this._fld.getBitmap("gui_infield_gui_mainmenue","ui_mainbar_icon_happy");
         if(_loc3_ || _loc3_)
         {
            §§goto(addr90);
         }
         addr95:
         _loc2_.valueColor = 5726299;
         if(_loc3_ || Boolean(_loc1_))
         {
            addr105:
            _loc1_.addItem(_loc2_);
         }
         return _loc1_;
      }
      
      public function addNewIconAt(param1:Array) : void
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         var _loc2_:SideMenueArchCategoryVO = null;
         for each(_loc2_ in this.entries.source)
         {
            if(!_loc6_)
            {
               §§push(_loc2_);
               §§push(param1.indexOf(_loc2_.type) == -1);
               if(!_loc6_)
               {
                  §§push(!§§pop());
               }
               §§pop().isNew = §§pop();
            }
         }
      }
   }
}

