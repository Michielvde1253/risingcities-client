package net.bigpoint.cityrama.model.field
{
   import flash.geom.Rectangle;
   import net.bigpoint.cityrama.model.common.Cuboid;
   import net.bigpoint.cityrama.model.field.vo.BillboardObjectVo;
   import net.bigpoint.cityrama.model.field.vo.ResidentialFieldObjectVo;
   import net.bigpoint.cityrama.model.field.vo.ShopFieldObjectVo;
   import net.bigpoint.cityrama.model.infrastructure.SecurityMatrixProxy;
   import net.bigpoint.cityrama.model.shop.NeedVo;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.ResidentialFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.ShopFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.BillboardObject;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.managers.HighlightManager;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class PlayFieldHighlightedObjectsProxy extends Proxy
   {
      public static const NAME:String = "PlayFieldHighlightedObjectsProxy";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!_loc1_)
      {
         NAME = "PlayFieldHighlightedObjectsProxy";
      }
      
      private var _highlitedShops:Vector.<ShopFieldObject>;
      
      private var _highlitedBuildings:Vector.<BillboardObject>;
      
      private var _highlitedBuildingsIDs:Vector.<Number>;
      
      private var _playFieldObjectProxy:PlayfieldObjectsProxy;
      
      private var _objectVothatMoves:BillboardObjectVo;
      
      private var _shopLocaleId:String;
      
      private var _buffRect:Rectangle;
      
      private var _testRect:Rectangle;
      
      private var _securityMatrixProxy:SecurityMatrixProxy;
      
      public function PlayFieldHighlightedObjectsProxy(param1:String = null, param2:Object = null)
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!_loc4_)
         {
            this._buffRect = new Rectangle();
            if(_loc3_)
            {
               this._testRect = new Rectangle();
               if(_loc3_ || Boolean(param2))
               {
               }
            }
            §§goto(addr43);
         }
         super(param1,param2);
         addr43:
      }
      
      override public function onRegister() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            this.init();
         }
      }
      
      private function init() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            this._playFieldObjectProxy = facade.retrieveProxy(PlayfieldObjectsProxy.NAME) as PlayfieldObjectsProxy;
            if(!(_loc2_ && _loc1_))
            {
               this._securityMatrixProxy = facade.retrieveProxy(SecurityMatrixProxy.NAME) as SecurityMatrixProxy;
               if(_loc1_)
               {
               }
            }
            this._highlitedBuildings = new Vector.<BillboardObject>();
            if(!_loc2_)
            {
               this._highlitedBuildingsIDs = new Vector.<Number>();
               if(_loc1_ || _loc1_)
               {
               }
            }
            §§goto(addr86);
         }
         this._highlitedShops = new Vector.<ShopFieldObject>();
         addr86:
      }
      
      override public function onRemove() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            this._playFieldObjectProxy = null;
            if(_loc1_)
            {
            }
            §§goto(addr50);
         }
         this._highlitedBuildings = null;
         if(_loc2_)
         {
            this._highlitedBuildingsIDs = null;
            if(_loc2_ || Boolean(this))
            {
               addr50:
               this._objectVothatMoves = null;
               if(_loc2_ || _loc2_)
               {
                  this._shopLocaleId = "";
                  if(_loc1_)
                  {
                  }
                  §§goto(addr68);
               }
               this._highlitedShops = null;
               §§goto(addr68);
            }
            addr68:
            return;
         }
         §§goto(addr50);
      }
      
      private function filterDoubles(param1:Vector.<ResidentialFieldObject>) : Vector.<ResidentialFieldObject>
      {
         var _loc10_:Boolean = true;
         var _loc11_:Boolean = false;
         var _loc3_:ResidentialFieldObject = null;
         var _loc4_:Boolean = false;
         var _loc5_:ResidentialFieldObject = null;
         var _loc2_:Vector.<ResidentialFieldObject> = new Vector.<ResidentialFieldObject>();
         for each(_loc3_ in param1)
         {
            if(_loc10_)
            {
               _loc4_ = false;
            }
            for each(_loc5_ in _loc2_)
            {
               if(!_loc11_)
               {
                  if(_loc3_ == _loc5_)
                  {
                     if(_loc11_)
                     {
                     }
                     addr71:
                     break;
                  }
                  continue;
               }
               _loc4_ = true;
               §§goto(addr71);
            }
            if(_loc10_ || Boolean(this))
            {
               if(_loc4_)
               {
                  continue;
               }
               if(!_loc10_)
               {
                  continue;
               }
            }
            _loc2_.push(_loc3_);
         }
         return _loc2_;
      }
      
      public function findAndHighlightBuildings(param1:Rectangle) : void
      {
         var _loc15_:Boolean = false;
         var _loc16_:Boolean = true;
         var _loc5_:BillboardObject = null;
         var _loc7_:ResidentialFieldObject = null;
         var _loc8_:BillboardObject = null;
         var _loc9_:* = NaN;
         var _loc10_:NeedVo = null;
         if(_loc16_)
         {
            §§push(this._playFieldObjectProxy);
            if(_loc16_)
            {
               if(!§§pop())
               {
                  if(!(_loc15_ && Boolean(param1)))
                  {
                     this.init();
                  }
               }
            }
            addr46:
            var _loc2_:Vector.<ResidentialFieldObject> = §§pop().getResidentialsByRect(param1);
            _loc2_ = this.filterDoubles(_loc2_);
            if(!(_loc15_ && Boolean(_loc2_)))
            {
               if(!_loc2_)
               {
                  if(!_loc15_)
                  {
                     return;
                  }
               }
            }
            var _loc3_:Vector.<BillboardObject> = new Vector.<BillboardObject>();
            var _loc4_:Vector.<BillboardObject> = new Vector.<BillboardObject>();
            var _loc6_:* = false;
            var _loc11_:* = 0;
            var _loc12_:* = this._highlitedBuildings;
            loop0:
            while(true)
            {
               §§push(§§hasnext(_loc12_,_loc11_));
               if(!(_loc15_ && Boolean(_loc3_)))
               {
                  if(!§§pop())
                  {
                     if(!_loc15_)
                     {
                        if(!(_loc15_ && Boolean(_loc2_)))
                        {
                           if(!_loc15_)
                           {
                              if(_loc3_.length > 0)
                              {
                                 if(!_loc15_)
                                 {
                                    this.resetHighlight(_loc3_);
                                    if(_loc16_)
                                    {
                                    }
                                 }
                                 addr383:
                                 _loc11_ = 0;
                                 addr382:
                                 if(!(_loc15_ && Boolean(this)))
                                 {
                                    addr391:
                                    _loc12_ = _loc4_;
                                    loop2:
                                    while(true)
                                    {
                                       §§push(§§hasnext(_loc12_,_loc11_));
                                       addr436:
                                       while(true)
                                       {
                                          if(!§§pop())
                                          {
                                             break loop2;
                                          }
                                          _loc7_ = §§nextvalue(_loc11_,_loc12_);
                                          if(_loc16_ || Boolean(_loc2_))
                                          {
                                             this._highlitedBuildings.push(_loc7_);
                                             if(_loc15_)
                                             {
                                                continue;
                                             }
                                             this._highlitedBuildingsIDs.push(_loc7_.residentialFieldObjectVo.buildingDTO.id);
                                             if(_loc15_)
                                             {
                                                continue;
                                             }
                                          }
                                          _loc7_.invalidateHighlightManager(HighlightManager.INMOVE_RANGE_TINT,true);
                                          continue loop2;
                                       }
                                    }
                                 }
                              }
                              §§push(0);
                              if(_loc16_ || Boolean(_loc3_))
                              {
                                 _loc11_ = §§pop();
                                 if(_loc16_ || Boolean(this))
                                 {
                                    _loc12_ = _loc2_;
                                    while(true)
                                    {
                                       §§push(§§hasnext(_loc12_,_loc11_));
                                       if(_loc16_ || Boolean(_loc2_))
                                       {
                                          break loop0;
                                       }
                                       break;
                                    }
                                    §§goto(addr436);
                                    addr355:
                                 }
                                 addr379:
                                 if(!_loc15_)
                                 {
                                    §§goto(addr382);
                                 }
                              }
                              §§goto(addr383);
                           }
                           §§goto(addr439);
                        }
                        §§goto(addr438);
                     }
                     addr438:
                     addr439:
                  }
                  _loc5_ = §§nextvalue(_loc11_,_loc12_);
                  if(_loc16_ || Boolean(_loc3_))
                  {
                     _loc6_ = false;
                  }
                  for each(_loc8_ in _loc2_)
                  {
                     if(_loc16_ || Boolean(_loc3_))
                     {
                        if(_loc5_.billboardObjectVo.buildingDTO.id != _loc8_.billboardObjectVo.buildingDTO.id)
                        {
                           continue;
                        }
                        if(_loc16_ || Boolean(this))
                        {
                           _loc6_ = true;
                        }
                     }
                  }
                  if(_loc16_)
                  {
                     if(_loc6_)
                     {
                        continue;
                     }
                     if(_loc15_ && Boolean(_loc3_))
                     {
                        continue;
                     }
                  }
                  _loc3_.push(_loc5_);
                  continue;
                  return;
               }
               break;
            }
            while(true)
            {
               if(!§§pop())
               {
                  if(_loc16_ || Boolean(_loc2_))
                  {
                     if(!(_loc15_ && Boolean(this)))
                     {
                        §§goto(addr379);
                     }
                     §§goto(addr391);
                  }
                  §§goto(addr437);
               }
               else
               {
                  _loc5_ = §§nextvalue(_loc11_,_loc12_);
                  if(_loc16_ || Boolean(param1))
                  {
                     §§push(false);
                     if(!(_loc15_ && Boolean(_loc3_)))
                     {
                        _loc6_ = §§pop();
                        if(_loc15_)
                        {
                        }
                        addr309:
                        §§push(_loc6_);
                     }
                     if(!§§pop())
                     {
                        if(!(_loc15_ && Boolean(param1)))
                        {
                           if(!(_loc5_ as ResidentialFieldObject).residentialFieldObjectVo.residentialNeeds)
                           {
                           }
                        }
                        addr325:
                        var _loc13_:* = 0;
                        addr326:
                        var _loc14_:* = (_loc5_ as ResidentialFieldObject).residentialFieldObjectVo.residentialNeeds;
                        loop4:
                        while(true)
                        {
                           §§push(§§hasnext(_loc14_,_loc13_));
                           addr352:
                           while(true)
                           {
                              if(!§§pop())
                              {
                                 break loop4;
                              }
                              _loc10_ = §§nextvalue(_loc13_,_loc14_);
                              if(_loc10_.shopLocaleId == this._shopLocaleId)
                              {
                                 if(!_loc15_)
                                 {
                                    _loc4_.push(_loc5_);
                                 }
                                 break loop4;
                              }
                              continue loop4;
                           }
                        }
                        addr353:
                        addr324:
                     }
                     §§goto(addr355);
                  }
                  §§push(0);
                  if(!(_loc15_ && Boolean(param1)))
                  {
                     _loc13_ = §§pop();
                     if(!(_loc15_ && Boolean(this)))
                     {
                        _loc14_ = this._highlitedBuildingsIDs;
                        if(!_loc15_)
                        {
                           while(true)
                           {
                              §§push(§§hasnext(_loc14_,_loc13_));
                              if(!(_loc15_ && Boolean(_loc2_)))
                              {
                                 if(!§§pop())
                                 {
                                    if(_loc15_)
                                    {
                                    }
                                    §§goto(addr353);
                                 }
                                 else
                                 {
                                    §§push(§§nextvalue(_loc13_,_loc14_));
                                    if(!_loc15_)
                                    {
                                       _loc9_ = §§pop();
                                       addr286:
                                       if(!_loc15_)
                                       {
                                          §§push(_loc5_.billboardObjectVo.buildingDTO.id);
                                       }
                                    }
                                    if(§§pop() != _loc9_)
                                    {
                                       continue;
                                    }
                                    if(_loc15_)
                                    {
                                    }
                                    §§goto(addr286);
                                 }
                                 §§goto(addr326);
                              }
                              break;
                           }
                           §§goto(addr352);
                        }
                        _loc6_ = true;
                        §§goto(addr286);
                     }
                     if(_loc16_)
                     {
                        §§goto(addr309);
                     }
                     §§goto(addr324);
                  }
                  §§goto(addr325);
               }
            }
         }
         §§goto(addr46);
         §§push(this._playFieldObjectProxy);
      }
      
      public function findAndHighlightEmergency(param1:Rectangle) : void
      {
         var _loc12_:Boolean = true;
         var _loc13_:Boolean = false;
         var _loc4_:BillboardObject = null;
         var _loc5_:Boolean = false;
         var _loc6_:BillboardObject = null;
         var _loc7_:BillboardObject = null;
         if(!_loc13_)
         {
            §§push(this._playFieldObjectProxy);
            if(_loc12_)
            {
               §§push(!§§pop());
               if(!(_loc13_ && _loc2_))
               {
                  if(!§§pop())
                  {
                     if(_loc12_)
                     {
                     }
                  }
                  addr53:
                  if(§§pop())
                  {
                     if(_loc12_)
                     {
                     }
                  }
                  §§push(this._playFieldObjectProxy);
               }
               §§pop();
               if(!(_loc13_ && _loc3_))
               {
                  §§goto(addr53);
                  §§push(!this._securityMatrixProxy);
               }
               §§goto(addr53);
            }
            var _loc2_:Vector.<BillboardObject> = §§pop().getEmergencyableBuildingsByRect(param1);
            var _loc3_:Vector.<BillboardObject> = new Vector.<BillboardObject>();
            if(_loc12_)
            {
               §§push(_loc2_ == null);
               if(_loc12_)
               {
                  if(!§§pop())
                  {
                     if(_loc12_ || Boolean(_loc2_))
                     {
                     }
                  }
                  addr98:
                  if(§§pop())
                  {
                     if(_loc12_ || Boolean(_loc2_))
                     {
                        addr106:
                        this.resetHighlight();
                     }
                  }
               }
               §§pop();
               if(_loc12_ || Boolean(this))
               {
                  §§goto(addr98);
                  §§push(_loc2_.length == 0);
               }
               §§goto(addr106);
            }
            var _loc8_:int = 0;
            var _loc9_:* = this._highlitedBuildings;
            loop0:
            while(true)
            {
               §§push(§§hasnext(_loc9_,_loc8_));
               if(!(_loc13_ && Boolean(this)))
               {
                  if(§§pop())
                  {
                     _loc4_ = §§nextvalue(_loc8_,_loc9_);
                     if(!(_loc13_ && Boolean(_loc3_)))
                     {
                        _loc5_ = false;
                     }
                     for each(_loc7_ in _loc2_)
                     {
                        if(!(_loc13_ && Boolean(param1)))
                        {
                           if(_loc4_.billboardObjectVo.buildingDTO.id != _loc7_.billboardObjectVo.buildingDTO.id)
                           {
                              continue;
                           }
                           if(_loc12_)
                           {
                              _loc5_ = true;
                           }
                        }
                     }
                     if(!(_loc13_ && Boolean(param1)))
                     {
                        if(_loc5_)
                        {
                           continue;
                        }
                        if(!_loc12_)
                        {
                           continue;
                        }
                     }
                     _loc3_.push(_loc4_);
                     continue;
                  }
                  if(_loc12_)
                  {
                     if(!_loc13_)
                     {
                        if(_loc12_ || Boolean(_loc2_))
                        {
                           if(_loc3_.length > 0)
                           {
                              if(_loc12_)
                              {
                                 this.resetHighlight(_loc3_);
                                 if(_loc13_)
                                 {
                                 }
                              }
                           }
                           _loc8_ = 0;
                           if(_loc12_ || Boolean(_loc2_))
                           {
                           }
                           addr272:
                        }
                        return;
                     }
                     _loc9_ = _loc2_;
                     while(true)
                     {
                        §§push(§§hasnext(_loc9_,_loc8_));
                        break loop0;
                     }
                  }
                  §§goto(addr272);
               }
               break;
            }
            while(true)
            {
               if(§§pop())
               {
                  _loc6_ = §§nextvalue(_loc8_,_loc9_);
                  if(_loc12_)
                  {
                     this._highlitedBuildings.push(_loc6_);
                     if(_loc12_)
                     {
                        this._highlitedBuildingsIDs.push(_loc6_.billboardObjectVo.buildingDTO.id);
                        if(_loc12_)
                        {
                           _loc6_.invalidateHighlightManager(HighlightManager.INMOVE_RANGE_TINT,true);
                        }
                     }
                  }
                  continue;
               }
               §§goto(addr271);
            }
         }
         this.init();
         §§goto(addr53);
      }
      
      public function resetHighlight(param1:Vector.<BillboardObject> = null) : void
      {
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = true;
         var _loc2_:BillboardObject = null;
         var _loc3_:BillboardObject = null;
         if(!_loc6_)
         {
            if(!param1)
            {
               var _loc4_:int = 0;
               if(_loc7_)
               {
                  addr110:
                  var _loc5_:* = this._highlitedBuildings;
                  loop0:
                  while(true)
                  {
                     §§push(§§hasnext(_loc5_,_loc4_));
                     addr134:
                     while(true)
                     {
                        if(!§§pop())
                        {
                           break loop0;
                        }
                        _loc3_ = §§nextvalue(_loc4_,_loc5_);
                        if(!(_loc6_ && Boolean(this)))
                        {
                           _loc3_.invalidateHighlightManager(HighlightManager.INMOVE_RANGE_TINT,false);
                        }
                        continue loop0;
                     }
                  }
               }
            }
            if(!(_loc6_ && Boolean(this)))
            {
               addr151:
               this._highlitedBuildings = new Vector.<BillboardObject>();
               if(!(_loc6_ && Boolean(_loc3_)))
               {
                  this._highlitedBuildingsIDs = new Vector.<Number>();
               }
            }
            §§goto(addr170);
         }
         _loc4_ = 0;
         _loc5_ = param1;
         while(true)
         {
            §§push(§§hasnext(_loc5_,_loc4_));
            if(!(_loc6_ && Boolean(param1)))
            {
               if(!§§pop())
               {
                  if(_loc7_ || Boolean(_loc3_))
                  {
                     if(_loc7_)
                     {
                        if(!(_loc7_ || Boolean(_loc2_)))
                        {
                           §§goto(addr151);
                        }
                     }
                     else
                     {
                        §§goto(addr110);
                     }
                     addr170:
                     return;
                  }
                  §§goto(addr110);
               }
               else
               {
                  _loc2_ = §§nextvalue(_loc4_,_loc5_);
                  if(!_loc6_)
                  {
                     _loc2_.invalidateHighlightManager(HighlightManager.INMOVE_RANGE_TINT,false);
                     if(_loc6_ && Boolean(param1))
                     {
                     }
                     addr63:
                     this._highlitedBuildings.splice(this._highlitedBuildings.indexOf(_loc2_),1);
                     continue;
                  }
                  this._highlitedBuildingsIDs.splice(this._highlitedBuildingsIDs.indexOf(_loc2_.billboardObjectVo.buildingDTO.id),1);
                  if(!_loc7_)
                  {
                     continue;
                  }
                  §§goto(addr63);
               }
            }
            break;
         }
         §§goto(addr134);
      }
      
      public function get objectVothatMoves() : BillboardObjectVo
      {
         return this._objectVothatMoves;
      }
      
      public function set objectVothatMoves(param1:BillboardObjectVo) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:ShopFieldObjectVo = null;
         if(!(_loc3_ && Boolean(param1)))
         {
            this._objectVothatMoves = param1;
            if(_loc4_ || Boolean(param1))
            {
            }
            §§goto(addr52);
         }
         if(param1 is ShopFieldObjectVo)
         {
            §§goto(addr52);
         }
         addr52:
         _loc2_ = param1 as ShopFieldObjectVo;
         if(_loc4_ || Boolean(_loc2_))
         {
            this._shopLocaleId = _loc2_.configPlayfieldItemVo.localeId;
         }
      }
      
      public function findAndHighlightShops(param1:Cuboid) : void
      {
         var _loc15_:Boolean = false;
         var _loc16_:Boolean = true;
         var _loc4_:ShopFieldObject = null;
         var _loc5_:* = false;
         var _loc6_:String = null;
         var _loc7_:NeedVo = null;
         var _loc8_:Rectangle = null;
         var _loc9_:Rectangle = null;
         var _loc10_:* = null;
         if(_loc16_)
         {
            if(!this._playFieldObjectProxy)
            {
               if(_loc16_)
               {
               }
            }
            §§goto(addr43);
         }
         this.init();
         addr43:
         var _loc2_:ResidentialFieldObjectVo = this.objectVothatMoves as ResidentialFieldObjectVo;
         var _loc3_:Vector.<ShopFieldObject> = this._playFieldObjectProxy.needShopList;
         if(_loc16_)
         {
            this._testRect.x = param1.left;
            if(_loc15_ && Boolean(_loc3_))
            {
            }
            §§goto(addr87);
         }
         this._testRect.y = param1.top;
         if(!_loc15_)
         {
            this._testRect.width = param1.width;
            if(!(_loc15_ && Boolean(this)))
            {
               addr87:
               this._testRect.height = param1.height;
               §§goto(addr92);
            }
         }
         addr92:
         var _loc11_:int = 0;
         var _loc12_:* = _loc3_;
         while(true)
         {
            for each(_loc4_ in _loc12_)
            {
               if(_loc16_)
               {
                  §§push(false);
                  if(!_loc15_)
                  {
                     _loc5_ = §§pop();
                     if(!_loc15_)
                     {
                        §§push(_loc4_.shopFieldObjectVo);
                        if(!_loc15_)
                        {
                           _loc6_ = §§pop().configPlayfieldItemVo.localeId;
                           if(_loc15_)
                           {
                           }
                        }
                        addr192:
                        _loc8_ = §§pop().satisfyRange;
                        §§push(_loc8_.width == 0);
                        if(!_loc15_)
                        {
                           if(!§§pop())
                           {
                              if(_loc16_ || Boolean(this))
                              {
                              }
                           }
                           addr217:
                           if(§§pop())
                           {
                              if(!(_loc15_ && Boolean(_loc3_)))
                              {
                                 break;
                              }
                           }
                           _loc8_.x = _loc4_.shopFieldObjectVo.matrixCoordinates.left - (_loc8_.width - _loc4_.shopFieldObjectVo.configPlayfieldItemVo.sizeX) / 2;
                           if(!(_loc15_ && Boolean(param1)))
                           {
                              _loc8_.y = _loc4_.shopFieldObjectVo.matrixCoordinates.top - (_loc8_.height - _loc4_.shopFieldObjectVo.configPlayfieldItemVo.sizeY) / 2;
                              if(!_loc15_)
                              {
                                 this._buffRect.x = _loc8_.x;
                                 if(_loc15_)
                                 {
                                 }
                                 addr305:
                                 _loc9_ = this._testRect.intersection(this._buffRect);
                                 §§push(_loc9_.width > 0);
                                 if(!(_loc15_ && Boolean(_loc3_)))
                                 {
                                    if(§§pop())
                                    {
                                       if(!_loc15_)
                                       {
                                          §§pop();
                                          addr368:
                                          if(!_loc15_)
                                          {
                                             §§push(_loc9_.height > 0);
                                          }
                                          _loc4_.invalidateHighlightManager(HighlightManager.INMOVE_RANGE_TINT,true);
                                          if(_loc16_ || Boolean(this))
                                          {
                                             addr380:
                                          }
                                          continue;
                                       }
                                    }
                                 }
                                 if(!§§pop())
                                 {
                                    _loc4_.invalidateHighlightManager(HighlightManager.INMOVE_RANGE_TINT,false);
                                    continue;
                                 }
                                 if(!(_loc15_ && Boolean(_loc3_)))
                                 {
                                    if(this._highlitedShops.indexOf(_loc4_) == -1)
                                    {
                                       if(!(_loc15_ && Boolean(_loc3_)))
                                       {
                                          this._highlitedShops.push(_loc4_);
                                          if(!_loc16_)
                                          {
                                             continue;
                                          }
                                       }
                                       §§goto(addr380);
                                    }
                                 }
                                 §§goto(addr368);
                              }
                              addr300:
                              this._buffRect.width = _loc8_.width;
                              §§goto(addr305);
                           }
                           this._buffRect.y = _loc8_.y;
                           if(!_loc15_)
                           {
                              this._buffRect.height = _loc8_.height;
                              if(_loc16_ || Boolean(param1))
                              {
                              }
                              §§goto(addr305);
                           }
                           §§goto(addr300);
                        }
                        §§pop();
                        if(_loc16_)
                        {
                           §§goto(addr217);
                           §§push(_loc8_.height == 0);
                        }
                        break;
                     }
                     var _loc13_:int = 0;
                     if(!(_loc15_ && Boolean(_loc2_)))
                     {
                        for each(_loc7_ in _loc2_.residentialNeeds)
                        {
                           §§push(_loc7_.shopLocaleId);
                           if(_loc16_)
                           {
                              §§push(§§pop());
                              if(_loc16_ || Boolean(_loc3_))
                              {
                                 _loc10_ = §§pop();
                                 if(!(_loc16_ || Boolean(this)))
                                 {
                                    continue;
                                 }
                                 §§push(_loc6_);
                              }
                           }
                           if(§§pop() == _loc10_)
                           {
                              if(_loc16_)
                              {
                                 _loc5_ = true;
                              }
                           }
                        }
                     }
                     if(_loc15_ && Boolean(param1))
                     {
                     }
                     addr182:
                     continue;
                  }
                  addr181:
                  if(!§§pop())
                  {
                     §§goto(addr182);
                  }
                  else
                  {
                     §§goto(addr192);
                     §§push(_loc4_.shopFieldObjectVo);
                  }
               }
               §§goto(addr181);
               §§push(_loc5_);
            }
            return;
         }
      }
      
      public function resetHighlightedShops() : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc1_:ShopFieldObject = null;
         for each(_loc1_ in this._highlitedShops)
         {
            if(!(_loc5_ && Boolean(_loc1_)))
            {
               _loc1_.invalidateHighlightManager(HighlightManager.INMOVE_RANGE_TINT,false);
            }
         }
         if(!_loc5_)
         {
            this._highlitedShops = new Vector.<ShopFieldObject>();
         }
      }
   }
}

