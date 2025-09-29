package net.bigpoint.cityrama.view.field
{
   import as3isolib.display.IsoGroup;
   import as3isolib.display.scene.IsoScene;
   import as3isolib.graphics.SolidColorFill;
   import as3isolib.graphics.Stroke;
   import com.greensock.TweenMax;
   import flash.geom.*;
   import net.bigpoint.cityrama.constants.*;
   import net.bigpoint.cityrama.model.*;
   import net.bigpoint.cityrama.model.common.Cuboid;
   import net.bigpoint.cityrama.model.events.EventProxy;
   import net.bigpoint.cityrama.model.field.*;
   import net.bigpoint.cityrama.model.field.interfaces.IBillboardObjectVo;
   import net.bigpoint.cityrama.model.field.interfaces.IEmergencyInfrastructureVO;
   import net.bigpoint.cityrama.model.field.interfaces.IGameObjectVo;
   import net.bigpoint.cityrama.model.field.vo.BillboardObjectVo;
   import net.bigpoint.cityrama.model.field.vo.BoulderObjectVo;
   import net.bigpoint.cityrama.model.field.vo.ClientFieldObjectVo;
   import net.bigpoint.cityrama.model.field.vo.DecorationFieldObjectVo;
   import net.bigpoint.cityrama.model.field.vo.ExpansionFieldObjectVo;
   import net.bigpoint.cityrama.model.field.vo.InfrastructureBuildingFieldObjectVo;
   import net.bigpoint.cityrama.model.field.vo.ResidentialFieldObjectVo;
   import net.bigpoint.cityrama.model.field.vo.ShopFieldObjectVo;
   import net.bigpoint.cityrama.model.game.*;
   import net.bigpoint.cityrama.model.preloader.*;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigInitialPlayfieldItemDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigPlayfieldItemDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigSecurityGradeDTO;
   import net.bigpoint.cityrama.model.sound.SoundProxy;
   import net.bigpoint.cityrama.model.urbies.*;
   import net.bigpoint.cityrama.model.urbies.vo.UrbieLifeVo;
   import net.bigpoint.cityrama.model.vo.ConfigFactory;
   import net.bigpoint.cityrama.view.field.ground.ui.components.BgPrimitive;
   import net.bigpoint.cityrama.view.field.ground.ui.components.BuffCoverageGridView;
   import net.bigpoint.cityrama.view.field.ground.ui.components.PlaneObject;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.ExpansionFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.ResidentialFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.ShopFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.factory.*;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.*;
   import net.bigpoint.cityrama.view.field.ui.components.interfaces.IEstablishedManagerImplementation;
   import net.bigpoint.cityrama.view.field.ui.components.interfaces.IPlaneObject;
   import net.bigpoint.field3d.interfaces.*;
   import net.bigpoint.util.*;
   import net.bigpoint.util.as3isolib.SortedIsoGroup;
   import org.puremvc.as3.interfaces.*;
   import org.puremvc.as3.patterns.mediator.*;
   
   public class FieldMediator extends Mediator implements IMediator
   {
      public static const NAME:String = "FieldMediator";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!(_loc2_ && _loc2_))
      {
         NAME = "FieldMediator";
      }
      
      private var _playfieldProxy:PlayfieldProxy;
      
      private var _playfieldObjectsProxy:PlayfieldObjectsProxy;
      
      private var _gameConfigProxy:GameConfigProxy;
      
      private var _timerProxy:TimerProxy;
      
      private var _urbiesProxy:UrbiesLifeProxy;
      
      private var _playfieldExpansionsProxy:PlayfieldExpansionsProxy;
      
      private var _playFieldHighlightedObjectsProxy:PlayFieldHighlightedObjectsProxy;
      
      private var _ePr:EventProxy;
      
      private var _buildingFactory:GameObjectFactory;
      
      private var _billboardGroup:SortedIsoGroup;
      
      private var _buffCoverageGridView:BuffCoverageGridView;
      
      private var _securityGradeHeatMapGroup:IsoGroup;
      
      public function FieldMediator(param1:String = null, param2:Object = null)
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         if(!_loc6_)
         {
            super(param1,param2);
            if(_loc5_ || Boolean(this))
            {
               this._playfieldProxy = facade.retrieveProxy(PlayfieldProxy.NAME) as PlayfieldProxy;
               if(_loc5_ || _loc3_)
               {
                  this._playfieldObjectsProxy = facade.retrieveProxy(PlayfieldObjectsProxy.NAME) as PlayfieldObjectsProxy;
                  if(!(_loc6_ && _loc3_))
                  {
                     this._gameConfigProxy = facade.retrieveProxy(GameConfigProxy.NAME) as GameConfigProxy;
                     if(_loc6_)
                     {
                     }
                  }
                  this._urbiesProxy = facade.retrieveProxy(UrbiesLifeProxy.NAME) as UrbiesLifeProxy;
                  if(_loc5_ || Boolean(this))
                  {
                  }
               }
               addr113:
               this._timerProxy = TimerProxy(facade.retrieveProxy(TimerProxy.NAME));
            }
            this._playfieldExpansionsProxy = facade.retrieveProxy(PlayfieldExpansionsProxy.NAME) as PlayfieldExpansionsProxy;
            if(_loc5_ || Boolean(this))
            {
               this._playFieldHighlightedObjectsProxy = facade.retrieveProxy(PlayFieldHighlightedObjectsProxy.NAME) as PlayFieldHighlightedObjectsProxy;
               if(_loc5_)
               {
                  §§goto(addr113);
               }
            }
         }
         var _loc3_:FilePreloadServiceProxy = facade.retrieveProxy(FilePreloadServiceProxy.NAME) as FilePreloadServiceProxy;
         var _loc4_:FileRuntimeLoadServiceProxy = facade.retrieveProxy(FileRuntimeLoadServiceProxy.NAME) as FileRuntimeLoadServiceProxy;
         if(!(_loc6_ && Boolean(_loc3_)))
         {
            this._buildingFactory = new GameObjectFactory(_loc3_.service,_loc4_.service,this._gameConfigProxy.config.tags);
            if(_loc5_ || Boolean(_loc3_))
            {
            }
            §§goto(addr185);
         }
         UrbieFactory.init(_loc3_.service,_loc4_.service);
         if(!(_loc6_ && Boolean(_loc3_)))
         {
            this.buildField();
         }
         addr185:
      }
      
      private function buildField() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            this._buffCoverageGridView = new BuffCoverageGridView();
            if(!(_loc2_ && _loc2_))
            {
               §§push(this._buffCoverageGridView);
               if(!(_loc2_ && Boolean(this)))
               {
                  §§pop().setSize(1,1,0);
                  §§goto(addr186);
               }
               §§pop().container.visible = false;
               if(_loc1_)
               {
                  this._billboardGroup = new SortedIsoGroup(this._playfieldProxy.fieldSize);
                  if(_loc1_)
                  {
                  }
               }
               this._billboardGroup.container.mouseEnabled = false;
               if(!(_loc2_ && Boolean(this)))
               {
                  addr104:
                  §§push(this.isoScene);
                  if(!(_loc2_ && _loc2_))
                  {
                     §§pop().addChild(this._billboardGroup);
                     if(_loc1_)
                     {
                     }
                     addr132:
                     this._securityGradeHeatMapGroup = new IsoGroup();
                     if(!(_loc2_ && Boolean(this)))
                     {
                        addr143:
                        §§push(this._securityGradeHeatMapGroup);
                        if(!(_loc2_ && _loc1_))
                        {
                           addr152:
                           §§pop().container.mouseChildren = false;
                           if(_loc1_ || _loc1_)
                           {
                           }
                           §§goto(addr186);
                        }
                        §§goto(addr171);
                     }
                     addr171:
                     §§pop().container.mouseEnabled = false;
                     if(_loc1_ || _loc1_)
                     {
                        §§goto(addr186);
                     }
                     addr186:
                     if(_loc1_ || _loc2_)
                     {
                        §§push(this._buffCoverageGridView);
                     }
                     this.isoScene.addChild(this._securityGradeHeatMapGroup);
                     return;
                     §§push(this._securityGradeHeatMapGroup);
                  }
                  §§pop().addChild(this._buffCoverageGridView);
                  if(_loc1_ || _loc1_)
                  {
                  }
                  §§goto(addr186);
               }
            }
            §§push(this.isoScene);
            if(_loc1_)
            {
               §§goto(addr104);
            }
            §§goto(addr186);
         }
         §§push(this._securityGradeHeatMapGroup);
         if(!(_loc2_ && _loc2_))
         {
            if(§§pop() == null)
            {
               if(_loc1_ || _loc1_)
               {
                  §§goto(addr132);
               }
               §§goto(addr186);
            }
            §§goto(addr143);
         }
         §§goto(addr152);
      }
      
      public function resetGroups() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc1_)
         {
            this._billboardGroup.removeAllChildren();
            if(!_loc1_)
            {
               §§push(this.isoScene);
               if(_loc2_ || _loc2_)
               {
                  §§pop().removeChild(this._billboardGroup);
                  if(_loc2_ || Boolean(this))
                  {
                  }
                  §§goto(addr95);
               }
               §§pop().removeChild(this._buffCoverageGridView);
               §§goto(addr66);
            }
            addr62:
            §§push(this.isoScene);
            if(!_loc1_)
            {
               addr66:
               if(!_loc1_)
               {
                  addr78:
                  this._securityGradeHeatMapGroup.removeAllChildren();
                  if(!(_loc1_ && _loc2_))
                  {
                     addr90:
                     this.isoScene.removeChild(this._securityGradeHeatMapGroup);
                     if(_loc2_)
                     {
                        §§goto(addr95);
                     }
                  }
               }
               addr95:
               this.buildField();
               return;
            }
            §§goto(addr90);
         }
         this._buffCoverageGridView.removeAllChildren();
         if(_loc2_ || _loc1_)
         {
            §§goto(addr62);
         }
         §§goto(addr78);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [ApplicationNotificationConstants.RENDER_TICK,ApplicationNotificationConstants.SHOW_NEED_ICONS,ApplicationNotificationConstants.HIDE_NEED_ICONS,ApplicationNotificationConstants.SHOW_ALL_ICONS,ApplicationNotificationConstants.SHOW_IMPROVEMENT_ICONS,ApplicationNotificationConstants.HIDE_IMPROVEMENT_ICONS,ApplicationNotificationConstants.HIDE_ALL_ICONS,ApplicationNotificationConstants.PLAYFIELD_MOVE_ITEM_CHECK_SHOPS_FOR_NEEDS,ApplicationNotificationConstants.PLAYFIELD_MOVE_ITEM_CHECK_ACTIVATED,ApplicationNotificationConstants.GROUND_ITEM_BUFFGRID_MOVE,ApplicationNotificationConstants.GROUND_ITEM_BUFFGRID_VISIBILITY_CHANGED,ApplicationNotificationConstants.PLAYFIELD_ADD_ITEM,ApplicationNotificationConstants.PLAYFIELD_REMOVE_ITEM,ApplicationNotificationConstants.PLAYFIELD_MOVE_ITEM,ApplicationNotificationConstants.FIELD_GENERATED,ApplicationNotificationConstants.FIELD_UPDATE_SINGLE_POSITION,ApplicationNotificationConstants.FIELD_ADD_TEMPORARY,ApplicationNotificationConstants.FIELD_REMOVE_TEMPORARY
         ,ApplicationNotificationConstants.FIELD_GENERATE_EXTENSIONS,ApplicationNotificationConstants.QUEST_STATE_CHANGED,ApplicationNotificationConstants.PLAYER_UNLOCKED_FEATURES_CHANGED];
      }
      
      private function addBillboard(param1:BillboardObjectVo) : IObject3D
      {
         var _loc16_:Boolean = false;
         var _loc17_:Boolean = true;
         var _loc2_:IObject3D = null;
         var _loc3_:ExpansionFieldObject = null;
         var _loc4_:ExpansionFieldObjectVo = null;
         var _loc5_:* = false;
         var _loc6_:ConfigPlayfieldItemDTO = null;
         var _loc7_:BillboardObject = null;
         var _loc8_:IGameObjectVo = null;
         var _loc9_:Cuboid = null;
         var _loc10_:ConfigInitialPlayfieldItemDTO = null;
         var _loc11_:BillboardObject = null;
         var _loc12_:* = 0;
         var _loc13_:* = null;
         if(_loc17_ || Boolean(_loc3_))
         {
            §§push(param1 is BoulderObjectVo);
            if(!_loc16_)
            {
               addr107:
               if(§§pop())
               {
                  if(!_loc16_)
                  {
                     §§push((param1 as BoulderObjectVo).isEventBoulder);
                     if(!(_loc16_ && Boolean(_loc3_)))
                     {
                        if(§§pop())
                        {
                           if(_loc17_ || Boolean(_loc2_))
                           {
                           }
                           §§goto(addr158);
                        }
                     }
                  }
                  addr152:
                  §§push(_loc2_ is ExpansionFieldObject);
               }
               if(!_loc2_)
               {
                  if(!(_loc16_ && Boolean(this)))
                  {
                     addr122:
                     _loc2_ = this.buildingFactory.getBillboardObject(param1 as IBillboardObjectVo);
                  }
                  §§goto(addr158);
               }
               _loc2_.setSize((param1 as BillboardObjectVo).matrix3dCoordinates.width * this._playfieldProxy.tileSize,(param1 as BillboardObjectVo).matrix3dCoordinates.height * this._playfieldProxy.tileSize,1);
               if(_loc17_ || Boolean(_loc3_))
               {
                  §§goto(addr152);
               }
               §§goto(addr158);
            }
            if(§§pop())
            {
               if(!_loc16_)
               {
                  addr158:
                  _loc2_.container.mouseChildren = false;
                  §§goto(addr162);
               }
               addr162:
               _loc3_ = ExpansionFieldObject(_loc2_);
               _loc4_ = _loc3_.billboardObjectVo as ExpansionFieldObjectVo;
               if(_loc17_)
               {
                  §§push(this._playfieldExpansionsProxy.isBuyableExpansions(_loc4_.configPlayfieldItemVo.id));
                  if(!_loc16_)
                  {
                     §§push(§§pop());
                  }
                  _loc5_ = §§pop();
                  if(!(_loc16_ && Boolean(param1)))
                  {
                     _loc4_.configOrigin = this._playfieldExpansionsProxy.getconfigExpansion(_loc4_.configPlayfieldItemVo.id);
                     if(_loc17_)
                     {
                        _loc3_.enableMouseOver = _loc5_;
                        if(_loc17_ || Boolean(param1))
                        {
                        }
                     }
                     addr238:
                     this._billboardGroup.addChild(_loc3_ as BillboardObject);
                     if(_loc17_)
                     {
                        _loc4_.rollOverRect.connectWith(_loc3_);
                     }
                  }
                  §§goto(addr250);
               }
               _loc3_.moveTo(_loc3_.billboardObjectVo.matrix3dCoordinates.x * this._playfieldProxy.tileSize,_loc3_.billboardObjectVo.matrix3dCoordinates.y * this._playfieldProxy.tileSize,1);
               if(_loc17_ || Boolean(_loc3_))
               {
                  §§goto(addr238);
               }
               §§goto(addr250);
            }
            else
            {
               _loc11_ = BillboardObject(_loc2_);
               _loc11_.setSize((param1 as BillboardObjectVo).matrix3dCoordinates.width * this._playfieldProxy.tileSize,(param1 as BillboardObjectVo).matrix3dCoordinates.height * this._playfieldProxy.tileSize,1);
               if(_loc17_)
               {
                  _loc11_.moveTo(_loc11_.billboardObjectVo.matrix3dCoordinates.x * this._playfieldProxy.tileSize,_loc11_.billboardObjectVo.matrix3dCoordinates.y * this._playfieldProxy.tileSize,1);
                  if(!_loc16_)
                  {
                     if(_loc11_.billboardObjectVo.isExpansionObject)
                     {
                        if(_loc16_ && Boolean(param1))
                        {
                        }
                        addr540:
                     }
                     addr648:
                     this._billboardGroup.addChild(_loc2_);
                  }
                  §§push(this._playfieldProxy.getGroundTypeByCoordinates(new Point(_loc11_.billboardObjectVo.matrix3dCoordinates.x,_loc11_.billboardObjectVo.matrix3dCoordinates.y)));
                  if(!_loc16_)
                  {
                     §§push(§§pop());
                     if(_loc17_)
                     {
                        _loc13_ = §§pop();
                        if(!_loc16_)
                        {
                           §§push(_loc13_);
                        }
                        §§goto(addr648);
                     }
                  }
                  var _loc14_:* = §§pop();
                  if(_loc17_)
                  {
                     §§push(ServerRestrictionConstants.BUILDINGLAND);
                     if(_loc17_)
                     {
                        §§push(_loc14_);
                        if(_loc17_ || Boolean(this))
                        {
                           if(§§pop() === §§pop())
                           {
                              if(_loc17_ || Boolean(_loc2_))
                              {
                              }
                              addr606:
                              loop1:
                              while(true)
                              {
                                 switch(§§pop())
                                 {
                                    case 2:
                                       §§push(12309449);
                                       if(!(_loc16_ && Boolean(_loc2_)))
                                       {
                                          §§push(§§pop());
                                          if(!_loc17_)
                                          {
                                             addr532:
                                             _loc12_ = §§pop();
                                             if(!(_loc16_ && Boolean(_loc3_)))
                                             {
                                                §§goto(addr540);
                                             }
                                             break loop1;
                                          }
                                          addr518:
                                          _loc12_ = §§pop();
                                       }
                                       continue;
                                       if(_loc17_)
                                       {
                                          addr521:
                                          break;
                                       }
                                       §§goto(addr648);
                                       break;
                                    case 3:
                                       §§push(6321253);
                                       if(_loc17_ || Boolean(_loc2_))
                                       {
                                          §§goto(addr532);
                                          §§push(§§pop());
                                       }
                                       continue;
                                    default:
                                       §§push(6984483);
                                       if(!_loc17_)
                                       {
                                          continue;
                                       }
                                       §§push(§§pop());
                                       if(_loc17_)
                                       {
                                          _loc12_ = §§pop();
                                          if(_loc17_)
                                          {
                                             break;
                                          }
                                       }
                                       else
                                       {
                                          §§goto(addr518);
                                       }
                                       §§goto(addr521);
                                 }
                              }
                           }
                           else
                           {
                              §§push(ServerRestrictionConstants.SNOW);
                              if(_loc17_)
                              {
                                 §§push(_loc14_);
                                 if(_loc17_)
                                 {
                                 }
                                 addr595:
                                 if(§§pop() !== §§pop())
                                 {
                                    §§push(0);
                                 }
                                 §§goto(addr606);
                              }
                           }
                           addr596:
                           §§push(3);
                           if(_loc17_ || Boolean(_loc2_))
                           {
                           }
                           §§goto(addr606);
                        }
                        if(§§pop() === §§pop())
                        {
                           if(_loc17_)
                           {
                              §§push(2);
                              if(!(_loc16_ && Boolean(param1)))
                              {
                                 addr591:
                              }
                           }
                           §§goto(addr606);
                        }
                        else
                        {
                           §§push(ServerRestrictionConstants.MOUNTAIN);
                        }
                        §§goto(addr596);
                     }
                     §§goto(addr595);
                     §§push(_loc14_);
                  }
                  §§push(1);
                  if(_loc16_)
                  {
                     §§goto(addr591);
                  }
                  §§goto(addr606);
               }
               TweenMax.to(_loc11_.presentation,0,{"colorMatrixFilter":{"saturation":0}});
               if(!_loc16_)
               {
                  TweenMax.to(_loc11_.presentation,0,{"colorTransform":{
                     "tint":_loc12_,
                     "tintAmount":0.75
                  }});
                  if(_loc16_)
                  {
                  }
               }
               §§goto(addr648);
            }
            return _loc2_;
         }
         §§push(this.buildingFactory);
         if(_loc17_ || Boolean(_loc2_))
         {
            §§push(§§pop().getBillboardObject(param1 as IBillboardObjectVo,this.eventProxy));
            if(!(_loc16_ && Boolean(param1)))
            {
               _loc2_ = §§pop();
               §§goto(addr107);
            }
         }
         §§goto(addr122);
      }
      
      private function addClientObject(param1:ClientFieldObjectVo) : IObject3D
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:ClientFieldObject = null;
         _loc2_ = this.buildingFactory.getClientFieldObject(param1);
         if(!(_loc4_ && _loc3_))
         {
            _loc2_.setSize(_loc2_.fieldMatrixObject3dVo.matrixCoordinates.width * this._playfieldProxy.tileSize,_loc2_.fieldMatrixObject3dVo.matrixCoordinates.height * this._playfieldProxy.tileSize,1);
            if(_loc3_ || Boolean(param1))
            {
               _loc2_.moveTo(_loc2_.fieldMatrixObject3dVo.matrixCoordinates.x * this._playfieldProxy.tileSize,_loc2_.fieldMatrixObject3dVo.matrixCoordinates.y * this._playfieldProxy.tileSize,1);
               if(_loc3_)
               {
               }
               §§goto(addr94);
            }
         }
         this._billboardGroup.addChild(_loc2_);
         addr94:
         return _loc2_;
      }
      
      private function addUrbie(param1:UrbieLifeVo) : IObject3D
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         var _loc2_:IObject3D = null;
         var _loc3_:UrbieLifeVo = param1 as UrbieLifeVo;
         _loc2_ = UrbieFactory.instance.getUrbie(param1 as UrbieLifeVo);
         if(_loc5_)
         {
            if(_loc2_ == null)
            {
               if(_loc5_)
               {
               }
            }
            var _loc4_:UrbieObject = UrbieObject(_loc2_);
            §§push(_loc4_.urbieLifeVo);
            if(_loc5_)
            {
               addr97:
               §§push(§§pop().config);
               if(!_loc6_)
               {
                  §§push(§§pop().id);
                  if(!(_loc6_ && Boolean(_loc3_)))
                  {
                     §§push("_bottom");
                     if(_loc5_)
                     {
                        §§push(§§pop().split(§§pop()).length >= 2);
                        if(_loc5_)
                        {
                           §§push(!§§pop());
                           if(_loc6_ && Boolean(_loc2_))
                           {
                           }
                           §§goto(addr106);
                        }
                        if(§§pop())
                        {
                           if(!(_loc6_ && Boolean(_loc3_)))
                           {
                              §§pop();
                              if(_loc5_)
                              {
                                 §§push(_loc4_.urbieLifeVo);
                              }
                              §§goto(addr162);
                           }
                        }
                        §§goto(addr106);
                     }
                     §§goto(addr99);
                  }
                  addr98:
                  addr99:
                  §§push(§§pop().split(§§pop()).length >= 2);
                  if(_loc5_)
                  {
                     §§push(!§§pop());
                  }
                  addr106:
                  if(§§pop())
                  {
                     if(_loc5_ || Boolean(_loc2_))
                     {
                        _loc4_.setSize(this._playfieldProxy.tileSize,this._playfieldProxy.tileSize,1);
                        if(_loc6_)
                        {
                        }
                        §§goto(addr192);
                     }
                     _loc4_.isAnimated = false;
                     §§goto(addr162);
                  }
                  else
                  {
                     §§push(_loc4_);
                     §§push(this._playfieldProxy.tileSize);
                     if(_loc5_ || Boolean(param1))
                     {
                        §§push(§§pop() / 2);
                     }
                     §§push(this._playfieldProxy.tileSize);
                     if(!(_loc6_ && Boolean(param1)))
                     {
                        addr159:
                        §§push(2);
                        if(!(_loc6_ && Boolean(param1)))
                        {
                           §§push(§§pop() / §§pop());
                        }
                        §§pop().setSize(§§pop(),§§pop(),§§pop());
                        if(!_loc6_)
                        {
                           §§goto(addr162);
                        }
                     }
                     §§goto(addr159);
                     §§push(1);
                  }
                  this._urbiesProxy.urbieObjectDictionary[_loc3_.id] = _loc4_;
                  if(!(_loc6_ && Boolean(_loc2_)))
                  {
                     addr162:
                     if(_loc6_)
                     {
                     }
                     this._billboardGroup.addChild(_loc4_);
                     §§goto(addr192);
                  }
                  addr192:
                  return _loc2_;
                  §§push("_top");
               }
               §§goto(addr98);
               §§push(§§pop().id);
            }
            §§goto(addr97);
            §§push(§§pop().config);
         }
         return null;
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc42_:Boolean = true;
         var _loc43_:Boolean = false;
         var _loc2_:Vector.<PlayfieldSwitchFieldObject> = null;
         var _loc3_:IObject3dVo = null;
         var _loc4_:* = false;
         var _loc5_:* = false;
         var _loc6_:BillboardObjectVo = null;
         var _loc7_:BillboardObject = null;
         var _loc8_:Cuboid = null;
         var _loc9_:BillboardObjectVo = null;
         var _loc10_:Rectangle = null;
         var _loc11_:Object = null;
         var _loc12_:BillboardObjectVo = null;
         var _loc13_:* = false;
         var _loc14_:* = false;
         var _loc15_:* = false;
         var _loc16_:PlayfieldSwitchFieldObject = null;
         var _loc17_:IObject3D = null;
         var _loc18_:BillboardObject = null;
         var _loc19_:BillboardObject = null;
         var _loc20_:ExpansionFieldObject = null;
         var _loc21_:UrbieObject = null;
         var _loc22_:SoundProxy = null;
         var _loc23_:IObject3D = null;
         var _loc24_:BillboardObject = null;
         var _loc25_:IPlaneObject = null;
         var _loc26_:BillboardObject = null;
         var _loc27_:ShopFieldObjectVo = null;
         var _loc28_:IEmergencyInfrastructureVO = null;
         var _loc29_:ConfigSecurityGradeDTO = null;
         var _loc30_:BillboardObject = null;
         var _loc31_:PlayfieldSwitchFieldObject = null;
         var _loc32_:BillboardObject = null;
         var _loc33_:PlayfieldSwitchFieldObject = null;
         var _loc34_:BillboardObject = null;
         var _loc35_:BillboardObject = null;
         var _loc36_:ResidentialFieldObject = null;
         var _loc37_:ShopFieldObject = null;
         var _loc38_:ResidentialFieldObject = null;
         var _loc39_:ShopFieldObject = null;
         var _loc40_:* = param1.getName();
         if(!(_loc43_ && Boolean(_loc3_)))
         {
            §§push(ApplicationNotificationConstants.PLAYER_UNLOCKED_FEATURES_CHANGED);
            if(_loc42_ || Boolean(_loc2_))
            {
               §§push(_loc40_);
               if(_loc42_ || Boolean(param1))
               {
                  if(§§pop() === §§pop())
                  {
                     if(!_loc42_)
                     {
                        addr2308:
                        §§push(12);
                        if(_loc42_ || Boolean(_loc3_))
                        {
                           addr2316:
                        }
                        else
                        {
                           addr2441:
                        }
                     }
                  }
                  else
                  {
                     §§push(ApplicationNotificationConstants.QUEST_STATE_CHANGED);
                     if(!_loc43_)
                     {
                        §§push(_loc40_);
                        if(!(_loc43_ && Boolean(_loc2_)))
                        {
                           if(§§pop() === §§pop())
                           {
                              if(!(_loc43_ && Boolean(this)))
                              {
                                 §§push(1);
                                 if(_loc43_ && Boolean(param1))
                                 {
                                    addr2176:
                                 }
                              }
                              else
                              {
                                 addr2106:
                                 §§push(4);
                                 if(!_loc42_)
                                 {
                                    addr2210:
                                 }
                              }
                           }
                           else
                           {
                              §§push(ApplicationNotificationConstants.FIELD_GENERATED);
                              if(_loc42_ || Boolean(_loc2_))
                              {
                                 §§push(_loc40_);
                                 if(_loc42_)
                                 {
                                    if(§§pop() === §§pop())
                                    {
                                       if(!_loc43_)
                                       {
                                          §§push(2);
                                          if(_loc43_ && Boolean(_loc2_))
                                          {
                                             addr2364:
                                          }
                                       }
                                       else
                                       {
                                          addr2385:
                                          §§push(15);
                                          if(!_loc43_)
                                          {
                                             addr2388:
                                          }
                                          else
                                          {
                                             addr2485:
                                          }
                                       }
                                    }
                                    else
                                    {
                                       §§push(ApplicationNotificationConstants.PLAYFIELD_ADD_ITEM);
                                       if(!(_loc43_ && Boolean(this)))
                                       {
                                          §§push(_loc40_);
                                          if(_loc43_ && Boolean(_loc3_))
                                          {
                                          }
                                          addr2300:
                                          if(§§pop() === §§pop())
                                          {
                                             if(!(_loc43_ && Boolean(_loc3_)))
                                             {
                                                §§goto(addr2308);
                                             }
                                             else
                                             {
                                                addr2433:
                                                §§push(17);
                                                if(_loc42_ || Boolean(_loc2_))
                                                {
                                                   §§goto(addr2441);
                                                }
                                             }
                                          }
                                          else
                                          {
                                             §§push(ApplicationNotificationConstants.HIDE_ALL_ICONS);
                                             if(_loc42_ || Boolean(this))
                                             {
                                                §§push(_loc40_);
                                                if(_loc42_)
                                                {
                                                   addr2329:
                                                   if(§§pop() === §§pop())
                                                   {
                                                      if(_loc42_)
                                                      {
                                                         addr2332:
                                                         §§push(13);
                                                         if(_loc43_ && Boolean(this))
                                                         {
                                                            §§goto(addr2388);
                                                         }
                                                      }
                                                   }
                                                   else
                                                   {
                                                      §§push(ApplicationNotificationConstants.SHOW_ALL_ICONS);
                                                      if(!(_loc43_ && Boolean(param1)))
                                                      {
                                                         addr2350:
                                                         §§push(_loc40_);
                                                         if(!(_loc43_ && Boolean(_loc2_)))
                                                         {
                                                            addr2358:
                                                            if(§§pop() === §§pop())
                                                            {
                                                               if(_loc42_)
                                                               {
                                                                  §§push(14);
                                                                  if(_loc42_)
                                                                  {
                                                                     §§goto(addr2364);
                                                                  }
                                                                  else
                                                                  {
                                                                     addr2472:
                                                                  }
                                                               }
                                                            }
                                                            else
                                                            {
                                                               §§push(ApplicationNotificationConstants.SHOW_IMPROVEMENT_ICONS);
                                                               if(!_loc43_)
                                                               {
                                                                  addr2369:
                                                                  §§push(_loc40_);
                                                                  if(_loc42_ || Boolean(_loc3_))
                                                                  {
                                                                  }
                                                               }
                                                               addr2398:
                                                               §§push(_loc40_);
                                                               if(!(_loc43_ && Boolean(this)))
                                                               {
                                                                  if(§§pop() === §§pop())
                                                                  {
                                                                     if(_loc42_)
                                                                     {
                                                                        §§push(16);
                                                                        if(!(_loc42_ || Boolean(_loc2_)))
                                                                        {
                                                                           §§goto(addr2441);
                                                                        }
                                                                     }
                                                                  }
                                                                  else
                                                                  {
                                                                     §§push(ApplicationNotificationConstants.SHOW_NEED_ICONS);
                                                                     if(_loc42_)
                                                                     {
                                                                        addr2422:
                                                                        §§push(_loc40_);
                                                                        if(_loc42_ || Boolean(_loc2_))
                                                                        {
                                                                           if(§§pop() === §§pop())
                                                                           {
                                                                              if(_loc42_)
                                                                              {
                                                                                 §§goto(addr2433);
                                                                              }
                                                                              else
                                                                              {
                                                                                 addr2469:
                                                                                 §§push(18);
                                                                                 if(!_loc43_)
                                                                                 {
                                                                                    §§goto(addr2472);
                                                                                 }
                                                                                 else
                                                                                 {
                                                                                    §§goto(addr2485);
                                                                                 }
                                                                              }
                                                                           }
                                                                           else
                                                                           {
                                                                              §§push(ApplicationNotificationConstants.HIDE_NEED_ICONS);
                                                                              if(_loc43_ && Boolean(param1))
                                                                              {
                                                                              }
                                                                           }
                                                                        }
                                                                     }
                                                                  }
                                                               }
                                                            }
                                                         }
                                                      }
                                                      addr2475:
                                                      if(§§pop() !== _loc40_)
                                                      {
                                                         §§push(20);
                                                      }
                                                   }
                                                   §§push(19);
                                                   if(!(_loc43_ && Boolean(param1)))
                                                   {
                                                      §§goto(addr2485);
                                                   }
                                                }
                                                addr2377:
                                                if(§§pop() === §§pop())
                                                {
                                                   if(!(_loc43_ && Boolean(_loc3_)))
                                                   {
                                                      §§goto(addr2385);
                                                   }
                                                   else
                                                   {
                                                      §§goto(addr2469);
                                                   }
                                                }
                                                else
                                                {
                                                   §§push(ApplicationNotificationConstants.HIDE_IMPROVEMENT_ICONS);
                                                   if(_loc42_ || Boolean(this))
                                                   {
                                                      §§goto(addr2398);
                                                   }
                                                   §§goto(addr2475);
                                                }
                                             }
                                             §§push(_loc40_);
                                             if(_loc42_)
                                             {
                                             }
                                             §§goto(addr2475);
                                          }
                                       }
                                       addr2133:
                                       §§push(_loc40_);
                                       if(!_loc43_)
                                       {
                                          if(§§pop() === §§pop())
                                          {
                                             if(!(_loc43_ && Boolean(param1)))
                                             {
                                                §§push(6);
                                                if(_loc43_)
                                                {
                                                   §§goto(addr2316);
                                                }
                                                else
                                                {
                                                   addr2147:
                                                }
                                             }
                                             else
                                             {
                                                addr2168:
                                                §§push(7);
                                                if(!(_loc43_ && Boolean(param1)))
                                                {
                                                   §§goto(addr2176);
                                                }
                                                else
                                                {
                                                   §§goto(addr2210);
                                                }
                                             }
                                          }
                                          else
                                          {
                                             §§push(ApplicationNotificationConstants.FIELD_UPDATE_SINGLE_POSITION);
                                             if(!(_loc43_ && Boolean(_loc2_)))
                                             {
                                                §§push(_loc40_);
                                                if(!(_loc43_ && Boolean(param1)))
                                                {
                                                   addr2165:
                                                   if(§§pop() === §§pop())
                                                   {
                                                      if(_loc42_)
                                                      {
                                                         §§goto(addr2168);
                                                      }
                                                      else
                                                      {
                                                         §§goto(addr2332);
                                                      }
                                                   }
                                                   else
                                                   {
                                                      §§push(ApplicationNotificationConstants.PLAYFIELD_MOVE_ITEM);
                                                      if(_loc43_ && Boolean(_loc2_))
                                                      {
                                                      }
                                                   }
                                                }
                                             }
                                          }
                                       }
                                    }
                                 }
                                 if(§§pop() === §§pop())
                                 {
                                    if(_loc42_ || Boolean(this))
                                    {
                                       §§push(3);
                                       if(_loc43_ && Boolean(_loc3_))
                                       {
                                          §§goto(addr2147);
                                       }
                                    }
                                    else
                                    {
                                       addr2125:
                                       §§push(5);
                                       if(_loc43_)
                                       {
                                          addr2239:
                                       }
                                    }
                                 }
                                 else
                                 {
                                    §§push(ApplicationNotificationConstants.FIELD_ADD_TEMPORARY);
                                    if(_loc42_)
                                    {
                                       §§push(_loc40_);
                                       if(!(_loc43_ && Boolean(param1)))
                                       {
                                          if(§§pop() === §§pop())
                                          {
                                             if(!(_loc43_ && Boolean(this)))
                                             {
                                                §§goto(addr2106);
                                             }
                                             else
                                             {
                                                addr2284:
                                                §§push(11);
                                                if(!_loc42_)
                                                {
                                                   §§goto(addr2364);
                                                }
                                             }
                                          }
                                          else
                                          {
                                             §§push(ApplicationNotificationConstants.PLAYFIELD_REMOVE_ITEM);
                                             if(!_loc43_)
                                             {
                                                §§push(_loc40_);
                                                if(_loc42_ || Boolean(param1))
                                                {
                                                   if(§§pop() === §§pop())
                                                   {
                                                      if(_loc42_)
                                                      {
                                                         §§goto(addr2125);
                                                      }
                                                      else
                                                      {
                                                         §§goto(addr2168);
                                                      }
                                                   }
                                                   else
                                                   {
                                                      §§push(ApplicationNotificationConstants.FIELD_REMOVE_TEMPORARY);
                                                      if(_loc42_)
                                                      {
                                                         §§goto(addr2133);
                                                      }
                                                   }
                                                }
                                                §§goto(addr2329);
                                             }
                                          }
                                       }
                                       §§goto(addr2165);
                                    }
                                    §§goto(addr2350);
                                 }
                              }
                              addr2249:
                              §§push(_loc40_);
                              if(!_loc43_)
                              {
                                 addr2252:
                                 if(§§pop() === §§pop())
                                 {
                                    if(!(_loc43_ && Boolean(_loc3_)))
                                    {
                                       §§push(10);
                                       if(!(_loc42_ || Boolean(_loc3_)))
                                       {
                                          §§goto(addr2316);
                                       }
                                    }
                                 }
                                 else
                                 {
                                    §§push(ApplicationNotificationConstants.PLAYFIELD_MOVE_ITEM_CHECK_ACTIVATED);
                                    if(_loc42_)
                                    {
                                    }
                                    §§goto(addr2422);
                                 }
                                 §§goto(addr2329);
                              }
                              §§goto(addr2377);
                           }
                        }
                        if(§§pop() === §§pop())
                        {
                           if(_loc42_ || Boolean(param1))
                           {
                              §§goto(addr2469);
                           }
                        }
                        else
                        {
                           §§goto(addr2475);
                           §§push(ApplicationNotificationConstants.RENDER_TICK);
                        }
                        §§goto(addr2329);
                     }
                     §§push(_loc40_);
                     if(_loc42_)
                     {
                        if(§§pop() === §§pop())
                        {
                           if(!(_loc43_ && Boolean(_loc3_)))
                           {
                              §§goto(addr2284);
                           }
                           else
                           {
                              §§goto(addr2308);
                           }
                        }
                        else
                        {
                           §§push(ApplicationNotificationConstants.GROUND_ITEM_BUFFGRID_MOVE);
                           if(!(_loc43_ && Boolean(param1)))
                           {
                              §§push(_loc40_);
                              if(_loc42_)
                              {
                                 §§goto(addr2300);
                              }
                              §§goto(addr2377);
                           }
                           §§goto(addr2422);
                        }
                     }
                     §§goto(addr2358);
                  }
                  §§goto(addr2490);
               }
               addr2194:
               if(§§pop() === §§pop())
               {
                  if(!(_loc43_ && Boolean(param1)))
                  {
                     §§push(8);
                     if(!(_loc43_ && Boolean(_loc3_)))
                     {
                        §§goto(addr2210);
                     }
                     else
                     {
                        §§goto(addr2388);
                     }
                  }
                  §§goto(addr2490);
               }
               else
               {
                  §§push(ApplicationNotificationConstants.GROUND_ITEM_BUFFGRID_VISIBILITY_CHANGED);
                  if(_loc42_)
                  {
                     §§push(_loc40_);
                     if(!(_loc43_ && Boolean(_loc2_)))
                     {
                        if(§§pop() === §§pop())
                        {
                           if(!(_loc43_ && Boolean(_loc3_)))
                           {
                              §§push(9);
                              if(_loc42_ || Boolean(this))
                              {
                                 §§goto(addr2239);
                              }
                              else
                              {
                                 §§goto(addr2316);
                              }
                           }
                           else
                           {
                              §§goto(addr2385);
                           }
                        }
                        else
                        {
                           §§push(ApplicationNotificationConstants.PLAYFIELD_MOVE_ITEM_CHECK_SHOPS_FOR_NEEDS);
                           if(!(_loc43_ && Boolean(this)))
                           {
                              §§goto(addr2249);
                           }
                           §§goto(addr2475);
                        }
                        §§goto(addr2490);
                     }
                     §§goto(addr2252);
                  }
                  §§goto(addr2369);
               }
            }
            §§push(_loc40_);
            if(!(_loc43_ && Boolean(_loc3_)))
            {
               §§goto(addr2194);
            }
            §§goto(addr2329);
         }
         §§push(0);
         if(!_loc42_)
         {
            §§goto(addr2388);
         }
         addr2490:
         loop18:
         switch(§§pop())
         {
            case 0:
            case 1:
               _loc2_ = this._playfieldObjectsProxy.playfieldSwitchObjects;
               if(_loc42_)
               {
                  _loc40_ = 0;
                  if(_loc42_ || Boolean(_loc3_))
                  {
                     for each(_loc16_ in _loc2_)
                     {
                        _loc16_.state = ConfigFactory.setPlayfieldSwitchFieldObjectVoState(_loc16_.playfieldSwitchFieldObjectVo);
                     }
                  }
                  if(_loc43_ && Boolean(_loc3_))
                  {
                     addr177:
                     break;
                  }
               }
               break;
            case 2:
               this.buildValidPlayfieldExpansions();
               if(_loc42_)
               {
                  sendNotification(ApplicationNotificationConstants.RENEW_EXPANSION_SALE_MARKER);
               }
               §§goto(addr177);
            case 3:
               _loc3_ = IObject3dVo(param1.getBody());
               if(_loc42_ || Boolean(_loc3_))
               {
                  if(_loc3_ != null)
                  {
                     if(!_loc43_)
                     {
                        §§push(_loc3_ is BillboardObjectVo);
                        if(_loc42_ || Boolean(param1))
                        {
                           if(§§pop())
                           {
                              if(_loc42_)
                              {
                              }
                           }
                           else
                           {
                              §§push(_loc3_ is UrbieLifeVo);
                              if(!_loc43_)
                              {
                                 if(§§pop())
                                 {
                                    if(!(_loc43_ && Boolean(this)))
                                    {
                                       _loc17_ = this.addUrbie(_loc3_ as UrbieLifeVo);
                                       if(_loc17_ == null)
                                       {
                                          if(!(_loc43_ && Boolean(param1)))
                                          {
                                             return;
                                          }
                                       }
                                       addr272:
                                       this._playfieldObjectsProxy.addObjectToObjectList(_loc17_);
                                    }
                                 }
                                 else
                                 {
                                    §§push(_loc3_ is ClientFieldObjectVo);
                                    if(_loc43_ && Boolean(_loc3_))
                                    {
                                       addr551:
                                       if(§§pop())
                                       {
                                          if(_loc43_)
                                          {
                                          }
                                       }
                                       addr571:
                                       break;
                                    }
                                    if(§§pop())
                                    {
                                       if(_loc43_)
                                       {
                                          addr297:
                                          _loc18_ = param1.getBody() as BillboardObject;
                                          _loc18_.presentation.visible = false;
                                          if(!_loc43_)
                                          {
                                             this._billboardGroup.addChild(_loc18_);
                                          }
                                          break;
                                       }
                                       _loc17_ = this.addClientObject(_loc3_ as ClientFieldObjectVo);
                                    }
                                    §§goto(addr272);
                                 }
                                 addr587:
                                 _loc24_ = param1.getBody() as BillboardObject;
                                 _loc24_.moveTo(_loc24_.billboardObjectVo.matrix3dCoordinates.x * this._playfieldProxy.tileSize,_loc24_.billboardObjectVo.matrix3dCoordinates.y * this._playfieldProxy.tileSize,0);
                                 if(_loc43_ && Boolean(this))
                                 {
                                    addr766:
                                    this._playFieldHighlightedObjectsProxy = facade.retrieveProxy(PlayFieldHighlightedObjectsProxy.NAME) as PlayFieldHighlightedObjectsProxy;
                                    if(!_loc43_)
                                    {
                                       addr778:
                                       this._playFieldHighlightedObjectsProxy.resetHighlightedShops();
                                    }
                                    break;
                                 }
                              }
                              addr554:
                              _loc23_ = param1.getBody() as IObject3D;
                              if(!(_loc43_ && Boolean(param1)))
                              {
                                 this._billboardGroup.removeChild(_loc23_);
                              }
                              §§goto(addr571);
                           }
                           addr650:
                           break;
                        }
                        addr321:
                        if(§§pop())
                        {
                           addr624:
                           if(_loc42_)
                           {
                              §§pop();
                              if(!(_loc43_ && Boolean(_loc2_)))
                              {
                                 §§push(param1.getBody() is PlaneObject);
                                 if(!(_loc43_ && Boolean(_loc3_)))
                                 {
                                    addr344:
                                    §§push(!§§pop());
                                    if(_loc43_)
                                    {
                                    }
                                    §§goto(addr551);
                                 }
                                 addr584:
                                 if(§§pop())
                                 {
                                    if(!_loc43_)
                                    {
                                       §§goto(addr587);
                                    }
                                 }
                                 else
                                 {
                                    §§push(param1.getBody() is IPlaneObject);
                                 }
                                 §§goto(addr650);
                              }
                              addr450:
                              _loc21_ = param1.getBody() as UrbieObject;
                              _loc22_ = facade.retrieveProxy(SoundProxy.NAME) as SoundProxy;
                              _loc22_.stopEmergencyCitizenSoundByCitizenID(_loc21_.urbieLifeVo.config.citizenID);
                              if(!_loc43_)
                              {
                                 §§push(this._urbiesProxy);
                                 if(_loc42_)
                                 {
                                    §§pop().urbieObjectDictionary[_loc21_.urbieLifeVo.id] = null;
                                    if(_loc43_ && Boolean(param1))
                                    {
                                    }
                                    addr527:
                                    _loc21_.removeAllListeners();
                                    if(_loc42_ || Boolean(this))
                                    {
                                       _loc21_.destroy();
                                    }
                                    break;
                                 }
                                 addr491:
                                 delete §§pop().urbieObjectDictionary[_loc21_.urbieLifeVo.id];
                                 if(_loc42_ || Boolean(_loc2_))
                                 {
                                    this._playfieldObjectsProxy.removeObjectFromObjectList(_loc21_);
                                    if(!(_loc43_ && Boolean(this)))
                                    {
                                       this._billboardGroup.removeChild(_loc21_);
                                       if(_loc42_)
                                       {
                                       }
                                    }
                                    RandomUtilities.cleanRemoveChild(_loc21_.presentation);
                                    if(!_loc43_)
                                    {
                                       §§goto(addr527);
                                    }
                                 }
                                 §§goto(addr527);
                              }
                              §§goto(addr491);
                              §§push(this._urbiesProxy);
                           }
                           if(!§§pop())
                           {
                           }
                           §§goto(addr650);
                        }
                        if(§§pop())
                        {
                           if(_loc42_ || Boolean(param1))
                           {
                              addr355:
                              _loc19_ = param1.getBody() as BillboardObject;
                              if(_loc42_ || Boolean(_loc2_))
                              {
                                 this._billboardGroup.removeChild(_loc19_);
                                 if(!(_loc43_ && Boolean(param1)))
                                 {
                                    this._playfieldObjectsProxy.removeObjectFromObjectList(_loc19_);
                                    if(_loc43_ && Boolean(_loc3_))
                                    {
                                    }
                                 }
                                 if(param1.getBody() is ExpansionFieldObject)
                                 {
                                    if(_loc42_)
                                    {
                                       _loc40_ = 0;
                                       if(!(_loc43_ && Boolean(_loc3_)))
                                       {
                                          for each(_loc20_ in this._playfieldObjectsProxy.expansionList)
                                          {
                                             _loc20_.enableMouseOver = this._playfieldExpansionsProxy.isBuyableExpansions(_loc20_.expansionFieldObjectVo.configPlayfieldItemVo.id);
                                          }
                                       }
                                    }
                                 }
                              }
                           }
                        }
                        §§push(param1.getBody() is UrbieObject);
                        if(!(_loc42_ || Boolean(_loc3_)))
                        {
                           §§goto(addr584);
                        }
                        if(§§pop())
                        {
                           if(!(_loc43_ && Boolean(_loc2_)))
                           {
                              §§goto(addr450);
                           }
                           else
                           {
                              §§goto(addr554);
                           }
                        }
                        §§goto(addr527);
                     }
                     _loc17_ = this.addBillboard(_loc3_ as BillboardObjectVo);
                     if(_loc42_)
                     {
                        §§goto(addr272);
                     }
                  }
                  break;
               }
               _loc25_ = param1.getBody() as IPlaneObject;
               _loc25_.moveTo(_loc25_.objectVo.matrix3dCoordinates.x * this._playfieldProxy.tileSize,_loc25_.objectVo.matrix3dCoordinates.y * this._playfieldProxy.tileSize,0);
               §§goto(addr650);
            case 4:
               §§push(param1.getBody() is BillboardObject);
               if(!(_loc43_ && Boolean(this)))
               {
                  if(§§pop())
                  {
                     if(_loc42_ || Boolean(this))
                     {
                        §§goto(addr297);
                     }
                     else
                     {
                        §§goto(addr355);
                     }
                  }
                  §§goto(addr297);
               }
               else
               {
                  §§goto(addr321);
               }
            case 5:
               §§push(param1.getBody() is BillboardObject);
               if(_loc42_)
               {
                  §§goto(addr321);
               }
               §§goto(addr344);
            case 6:
               §§push(param1.getBody() is IObject3D);
               if(!(_loc43_ && Boolean(this)))
               {
                  §§goto(addr551);
               }
               else
               {
                  §§goto(addr584);
               }
            case 7:
               §§push(param1.getBody() is BillboardObject);
               if(_loc42_ || Boolean(param1))
               {
                  §§goto(addr584);
               }
               §§goto(addr624);
            case 8:
               §§push(param1.getBody() is BillboardObject);
               if(!_loc43_)
               {
                  if(§§pop())
                  {
                     if(_loc42_)
                     {
                        _loc26_ = param1.getBody() as BillboardObject;
                        _loc26_.moveTo(_loc26_.billboardObjectVo.matrix3dCoordinates.x * this._playfieldProxy.tileSize,_loc26_.billboardObjectVo.matrix3dCoordinates.y * this._playfieldProxy.tileSize,1);
                        if(!(_loc43_ && Boolean(param1)))
                        {
                           _loc26_.presentation.visible = true;
                        }
                     }
                     else
                     {
                        addr748:
                        if(_loc5_ == true)
                        {
                           if(_loc42_)
                           {
                              §§push(this._playFieldHighlightedObjectsProxy);
                              if(_loc42_ || Boolean(_loc2_))
                              {
                                 if(§§pop() == null)
                                 {
                                    if(!_loc43_)
                                    {
                                       §§goto(addr766);
                                    }
                                 }
                              }
                              §§goto(addr778);
                           }
                           §§goto(addr766);
                        }
                     }
                  }
                  break;
               }
               addr733:
               _loc5_ = §§pop();
               if(!_loc43_)
               {
                  addr738:
                  this._buffCoverageGridView.container.visible = _loc4_;
                  if(!(_loc43_ && Boolean(param1)))
                  {
                     §§goto(addr748);
                  }
               }
               §§goto(addr778);
            case 9:
               §§push(Boolean(param1.getBody()));
               if(_loc42_ || Boolean(_loc2_))
               {
                  _loc4_ = §§pop();
                  if(!_loc43_)
                  {
                     §§push(this._buffCoverageGridView);
                     if(_loc42_ || Boolean(this))
                     {
                        §§push(Boolean(§§pop().container.visible));
                        if(_loc42_ || Boolean(this))
                        {
                           §§goto(addr733);
                        }
                     }
                     §§goto(addr738);
                  }
                  §§goto(addr766);
               }
               §§goto(addr748);
            case 10:
               _loc6_ = BillboardObjectVo(param1.getBody());
               if(_loc42_ || Boolean(this))
               {
                  §§push(this._playFieldHighlightedObjectsProxy);
                  if(!(_loc43_ && Boolean(_loc2_)))
                  {
                     §§pop().objectVothatMoves = _loc6_;
                     if(_loc42_)
                     {
                     }
                     addr812:
                     break;
                  }
                  addr809:
                  §§pop().findAndHighlightShops(_loc6_.matrix3dCoordinates);
                  §§goto(addr812);
               }
               §§goto(addr809);
               §§push(this._playFieldHighlightedObjectsProxy);
            case 11:
               _loc7_ = BillboardObject(param1.getBody());
               _loc8_ = _loc7_.billboardObjectVo.matrix3dCoordinates.clone() as Cuboid;
               _loc8_.width += 2;
               if(_loc42_)
               {
                  _loc8_.height += 2;
                  if(_loc42_ || Boolean(param1))
                  {
                     --_loc8_.x;
                     if(_loc42_)
                     {
                        --_loc8_.y;
                        if(_loc43_ && Boolean(_loc3_))
                        {
                        }
                        addr887:
                        break;
                     }
                     _loc7_.billboardObjectVo.isConnectedToStreet = this._playfieldObjectsProxy.iPlaneObjectVosByCuboid(_loc8_).length > 0;
                     if(_loc43_ && Boolean(_loc3_))
                     {
                     }
                     §§goto(addr887);
                  }
               }
               _loc7_.invalidateIconStateManager();
               §§goto(addr887);
            case 12:
               _loc9_ = BillboardObjectVo(param1.getBody());
               §§push(_loc9_ is ShopFieldObjectVo);
               if(_loc42_ || Boolean(_loc3_))
               {
                  if(§§pop())
                  {
                     if(!_loc43_)
                     {
                        _loc27_ = ShopFieldObjectVo(param1.getBody());
                        _loc10_ = _loc27_.satisfyRange;
                        if(_loc43_)
                        {
                        }
                        addr1292:
                        §§push(this._playFieldHighlightedObjectsProxy);
                        if(_loc42_)
                        {
                           addr1296:
                           §§pop().findAndHighlightBuildings(_loc10_);
                           addr1318:
                           if(!_loc42_)
                           {
                              addr1307:
                              §§push(this._playFieldHighlightedObjectsProxy);
                           }
                           else
                           {
                              addr1300:
                           }
                           break;
                        }
                        §§pop().findAndHighlightEmergency(_loc10_);
                        if(_loc43_ && Boolean(_loc2_))
                        {
                           addr1600:
                           break;
                        }
                        §§goto(addr1318);
                     }
                     addr1065:
                     §§push(_loc10_.width == 0);
                     if(_loc42_ || Boolean(this))
                     {
                        if(!§§pop())
                        {
                           if(_loc42_)
                           {
                              §§pop();
                              if(!_loc43_)
                              {
                                 §§push(_loc10_.height == 0);
                                 if(_loc42_ || Boolean(_loc3_))
                                 {
                                 }
                              }
                              addr1365:
                              §§push(0);
                              if(!(_loc43_ && Boolean(_loc3_)))
                              {
                                 _loc40_ = §§pop();
                                 if(!_loc43_)
                                 {
                                    §§push(this._playfieldObjectsProxy);
                                    if(_loc42_)
                                    {
                                       var _loc41_:* = §§pop().playfieldSwitchObjects;
                                       while(true)
                                       {
                                          §§push(§§hasnext(_loc41_,_loc40_));
                                          if(_loc42_)
                                          {
                                             if(§§pop())
                                             {
                                                continue;
                                             }
                                             if(!(_loc43_ && Boolean(_loc3_)))
                                             {
                                                if(_loc42_)
                                                {
                                                   if(_loc42_)
                                                   {
                                                      addr1410:
                                                      break loop18;
                                                   }
                                                }
                                                else
                                                {
                                                   addr1459:
                                                   if(!(_loc43_ && Boolean(this)))
                                                   {
                                                      addr1467:
                                                      §§push(0);
                                                      if(_loc42_ || Boolean(_loc3_))
                                                      {
                                                         addr1475:
                                                         _loc40_ = §§pop();
                                                         if(_loc42_ || Boolean(this))
                                                         {
                                                            addr1483:
                                                            §§push(this._playfieldObjectsProxy);
                                                            if(_loc42_ || Boolean(this))
                                                            {
                                                            }
                                                         }
                                                      }
                                                      else
                                                      {
                                                         addr1603:
                                                         _loc40_ = §§pop();
                                                         if(_loc42_ || Boolean(param1))
                                                         {
                                                            addr1611:
                                                            §§push(this._playfieldObjectsProxy);
                                                         }
                                                      }
                                                      addr1640:
                                                   }
                                                   §§goto(addr1600);
                                                }
                                                addr1641:
                                                break loop18;
                                             }
                                             addr1516:
                                             if(!(_loc42_ || Boolean(param1)))
                                             {
                                                §§goto(addr1611);
                                             }
                                             §§goto(addr1641);
                                          }
                                          addr1513:
                                          loop7:
                                          while(true)
                                          {
                                             if(!§§pop())
                                             {
                                                if(!_loc43_)
                                                {
                                                   §§goto(addr1516);
                                                }
                                                addr1639:
                                                §§goto(addr1640);
                                             }
                                             else
                                             {
                                                _loc33_ = §§nextvalue(_loc40_,_loc41_);
                                                _loc33_.iconVisibility = true;
                                                while(true)
                                                {
                                                   §§push(§§hasnext(_loc41_,_loc40_));
                                                   if(_loc42_ || Boolean(param1))
                                                   {
                                                      continue loop7;
                                                   }
                                                   loop6:
                                                   while(true)
                                                   {
                                                      if(!§§pop())
                                                      {
                                                         if(_loc42_ || Boolean(_loc2_))
                                                         {
                                                            addr1589:
                                                            if(_loc42_)
                                                            {
                                                               if(!(_loc43_ && Boolean(param1)))
                                                               {
                                                                  §§goto(addr1600);
                                                               }
                                                            }
                                                            else
                                                            {
                                                               §§goto(addr1611);
                                                            }
                                                            §§goto(addr1641);
                                                         }
                                                         §§goto(addr1639);
                                                      }
                                                      else
                                                      {
                                                         _loc34_ = §§nextvalue(_loc40_,_loc41_);
                                                         _loc34_.billboardObjectVo.currentApplicationMode = ApplicationModeProxy.MODE_IMPROVEMENT;
                                                         if(!(_loc43_ && Boolean(this)))
                                                         {
                                                            _loc34_.invalidateIconStateManager();
                                                         }
                                                         while(true)
                                                         {
                                                            §§push(§§hasnext(_loc41_,_loc40_));
                                                            if(_loc43_ && Boolean(_loc2_))
                                                            {
                                                               break;
                                                            }
                                                            continue loop6;
                                                         }
                                                         addr1573:
                                                      }
                                                   }
                                                   _loc33_ = §§nextvalue(_loc40_,_loc41_);
                                                   _loc33_.iconVisibility = true;
                                                }
                                                addr1505:
                                             }
                                             addr1638:
                                             loop3:
                                             while(§§pop())
                                             {
                                                _loc35_ = §§nextvalue(_loc40_,_loc41_);
                                                _loc35_.billboardObjectVo.currentApplicationMode = "";
                                                if(!(_loc43_ && Boolean(this)))
                                                {
                                                   _loc35_.iconVisibility = false;
                                                }
                                                while(true)
                                                {
                                                   continue loop3;
                                                }
                                             }
                                             §§goto(addr1639);
                                          }
                                          _loc31_ = §§nextvalue(_loc40_,_loc41_);
                                          _loc31_.iconVisibility = false;
                                       }
                                    }
                                    _loc41_ = §§pop().playfieldSwitchObjects;
                                    §§goto(addr1505);
                                 }
                                 if(_loc42_)
                                 {
                                    addr1527:
                                    break;
                                 }
                                 §§goto(addr1641);
                              }
                              else
                              {
                                 addr1420:
                                 _loc40_ = §§pop();
                                 if(_loc42_)
                                 {
                                    §§push(this._playfieldObjectsProxy);
                                    if(!(_loc43_ && Boolean(_loc3_)))
                                    {
                                       _loc41_ = §§pop().billboardList;
                                       while(true)
                                       {
                                          §§push(§§hasnext(_loc41_,_loc40_));
                                          if(!_loc43_)
                                          {
                                             if(§§pop())
                                             {
                                                continue;
                                             }
                                             if(!_loc43_)
                                             {
                                                if(_loc42_ || Boolean(this))
                                                {
                                                   §§goto(addr1459);
                                                }
                                                §§goto(addr1483);
                                             }
                                             §§goto(addr1639);
                                          }
                                          break;
                                          _loc32_ = §§nextvalue(_loc40_,_loc41_);
                                          _loc32_.iconVisibility = true;
                                       }
                                       §§goto(addr1513);
                                    }
                                 }
                                 else
                                 {
                                    addr1545:
                                    §§push(this._playfieldObjectsProxy);
                                    if(_loc42_)
                                    {
                                       _loc41_ = §§pop().billboardList;
                                       §§goto(addr1573);
                                    }
                                 }
                              }
                              _loc41_ = §§pop().billboardList;
                              §§goto(addr1637);
                           }
                        }
                        if(§§pop())
                        {
                           if(!_loc43_)
                           {
                              §§push(this._buffCoverageGridView);
                              if(!_loc43_)
                              {
                                 §§pop().container.visible = false;
                                 if(!_loc43_)
                                 {
                                    §§push(this._playFieldHighlightedObjectsProxy);
                                    if(_loc42_ || Boolean(this))
                                    {
                                       §§pop().resetHighlight();
                                       if(!(_loc43_ && Boolean(_loc2_)))
                                       {
                                          return;
                                       }
                                       addr1261:
                                       §§push(this._playFieldHighlightedObjectsProxy);
                                       if(!(_loc43_ && Boolean(_loc3_)))
                                       {
                                          addr1270:
                                          §§pop().objectVothatMoves = _loc9_;
                                          if(_loc43_ && Boolean(_loc2_))
                                          {
                                          }
                                          §§goto(addr1300);
                                       }
                                    }
                                    §§goto(addr1296);
                                 }
                                 §§push(_loc9_ is ShopFieldObjectVo);
                                 if(!(_loc43_ && Boolean(_loc2_)))
                                 {
                                    if(§§pop())
                                    {
                                       if(_loc43_)
                                       {
                                          §§goto(addr1467);
                                       }
                                    }
                                    else
                                    {
                                       §§push(_loc9_ is IEmergencyInfrastructureVO);
                                    }
                                    §§goto(addr1296);
                                 }
                              }
                              else
                              {
                                 addr1172:
                                 §§pop().container.visible = true;
                                 if(!_loc43_)
                                 {
                                    addr1220:
                                    §§push(this._buffCoverageGridView);
                                    if(_loc42_ || Boolean(param1))
                                    {
                                       addr1226:
                                       §§push(_loc10_.width * this._playfieldProxy.tileSize);
                                       if(!(_loc43_ && Boolean(_loc2_)))
                                       {
                                          §§push(_loc10_.height * this._playfieldProxy.tileSize);
                                          if(!(_loc43_ && Boolean(_loc3_)))
                                          {
                                             §§push(0);
                                             if(_loc42_)
                                             {
                                                §§pop().setSize(§§pop(),§§pop(),§§pop());
                                                if(!_loc43_)
                                                {
                                                   §§push(this._buffCoverageGridView);
                                                }
                                                §§goto(addr1307);
                                             }
                                             addr1233:
                                             §§pop().moveTo(§§pop(),§§pop(),§§pop());
                                             if(_loc42_)
                                             {
                                                §§push(this._playFieldHighlightedObjectsProxy);
                                                if(!_loc43_)
                                                {
                                                   if(§§pop() == null)
                                                   {
                                                      if(!_loc43_)
                                                      {
                                                         this._playFieldHighlightedObjectsProxy = facade.retrieveProxy(PlayFieldHighlightedObjectsProxy.NAME) as PlayFieldHighlightedObjectsProxy;
                                                         if(_loc42_)
                                                         {
                                                         }
                                                      }
                                                   }
                                                   §§goto(addr1261);
                                                }
                                                §§goto(addr1270);
                                             }
                                             §§goto(addr1527);
                                          }
                                          addr1232:
                                          §§goto(addr1233);
                                          §§push(1);
                                       }
                                       §§goto(addr1232);
                                       §§push(_loc10_.y * this._playfieldProxy.tileSize);
                                    }
                                    §§goto(addr1226);
                                    §§push(_loc10_.x * this._playfieldProxy.tileSize);
                                 }
                              }
                              §§goto(addr1292);
                           }
                           §§goto(addr1600);
                        }
                        else
                        {
                           _loc10_.x = _loc9_.matrixCoordinates.x - (_loc10_.width - _loc9_.configPlayfieldItemVo.sizeX) / 2;
                           if(!(_loc43_ && Boolean(_loc2_)))
                           {
                              _loc10_.y = _loc9_.matrixCoordinates.y - (_loc10_.height - _loc9_.configPlayfieldItemVo.sizeY) / 2;
                              if(!_loc43_)
                              {
                                 §§push(this._buffCoverageGridView);
                                 if(!(_loc43_ && Boolean(this)))
                                 {
                                    §§goto(addr1172);
                                 }
                                 §§goto(addr1220);
                              }
                              §§goto(addr1365);
                           }
                        }
                        §§goto(addr1410);
                     }
                     if(§§pop())
                     {
                        if(!_loc43_)
                        {
                           §§goto(addr1307);
                        }
                        else
                        {
                           §§goto(addr1365);
                        }
                     }
                     §§goto(addr1296);
                  }
                  else
                  {
                     §§push(_loc9_ is DecorationFieldObjectVo);
                     if(_loc42_)
                     {
                     }
                     addr930:
                     §§pop();
                     if(_loc42_)
                     {
                        addr936:
                        if(!(_loc9_ is InfrastructureBuildingFieldObjectVo))
                        {
                           return;
                        }
                        if(_loc43_)
                        {
                        }
                        §§goto(addr1065);
                     }
                  }
                  _loc10_ = new Rectangle(0,0,0,0);
                  if(_loc42_)
                  {
                     if(_loc9_ is IEmergencyInfrastructureVO)
                     {
                     }
                     addr1063:
                     §§goto(addr1065);
                  }
                  _loc28_ = _loc9_ as IEmergencyInfrastructureVO;
                  if(_loc42_ || Boolean(this))
                  {
                     _loc40_ = 0;
                     if(_loc42_ || Boolean(param1))
                     {
                        for each(_loc29_ in _loc28_.listOfGrades)
                        {
                           §§push(_loc29_.rangeX);
                           if(_loc42_ || Boolean(this))
                           {
                              §§push(2);
                              if(_loc42_ || Boolean(_loc3_))
                              {
                                 addr1040:
                                 §§push(§§pop() * §§pop());
                                 if(_loc42_ || Boolean(param1))
                                 {
                                    if(§§pop() + _loc9_.configPlayfieldItemVo.sizeX > _loc10_.width)
                                    {
                                       if(_loc42_)
                                       {
                                          _loc10_.width = _loc29_.rangeX * 2 + _loc9_.configPlayfieldItemVo.sizeX;
                                          if(_loc42_ || Boolean(_loc3_))
                                          {
                                          }
                                          addr1049:
                                          _loc10_.height = _loc29_.rangeY * 2 + _loc9_.configPlayfieldItemVo.sizeY;
                                       }
                                       continue;
                                    }
                                    §§push(_loc29_.rangeY);
                                 }
                                 if(§§pop() + _loc9_.configPlayfieldItemVo.sizeY <= _loc10_.height)
                                 {
                                    continue;
                                 }
                                 if(!_loc42_)
                                 {
                                    continue;
                                 }
                                 §§goto(addr1049);
                              }
                              addr1039:
                              §§goto(addr1040);
                              §§push(§§pop() * §§pop());
                           }
                           §§goto(addr1039);
                           §§push(2);
                        }
                     }
                  }
                  §§goto(addr1063);
               }
               if(!§§pop())
               {
                  if(_loc42_)
                  {
                     §§goto(addr930);
                  }
               }
               §§goto(addr936);
            case 13:
               §§push(0);
               if(!_loc43_)
               {
                  _loc40_ = §§pop();
                  if(_loc42_)
                  {
                     §§push(this._playfieldObjectsProxy);
                     if(_loc42_ || Boolean(_loc3_))
                     {
                        _loc41_ = §§pop().billboardList;
                        while(true)
                        {
                           §§push(§§hasnext(_loc41_,_loc40_));
                           if(_loc42_)
                           {
                              if(§§pop())
                              {
                                 continue;
                              }
                              if(!_loc43_)
                              {
                                 if(!_loc43_)
                                 {
                                    if(!(_loc43_ && Boolean(_loc2_)))
                                    {
                                       §§goto(addr1365);
                                    }
                                    §§goto(addr1467);
                                 }
                              }
                              §§goto(addr1589);
                           }
                           §§goto(addr1638);
                           _loc30_ = §§nextvalue(_loc40_,_loc41_);
                           _loc30_.iconVisibility = false;
                        }
                     }
                     §§goto(addr1365);
                  }
                  §§goto(addr1483);
               }
               §§goto(addr1475);
            case 14:
               §§push(0);
               if(!(_loc43_ && Boolean(_loc2_)))
               {
                  §§goto(addr1420);
               }
               §§goto(addr1475);
            case 15:
               §§push(0);
               if(_loc42_ || Boolean(_loc3_))
               {
                  _loc40_ = §§pop();
                  if(_loc42_ || Boolean(_loc3_))
                  {
                     §§goto(addr1545);
                  }
               }
               else
               {
                  §§goto(addr1603);
               }
               §§goto(addr1467);
            case 16:
               §§goto(addr1603);
               §§push(0);
            case 17:
               _loc11_ = Object(param1.getBody());
               _loc12_ = _loc11_.vo;
               if(_loc42_ || Boolean(this))
               {
                  §§push(Boolean(_loc11_.rollOver));
                  if(_loc42_)
                  {
                     _loc13_ = §§pop();
                     if(_loc42_ || Boolean(param1))
                     {
                        if(_loc12_ != null)
                        {
                           if(_loc42_)
                           {
                              §§push(_loc12_ is ShopFieldObjectVo);
                              if(_loc43_)
                              {
                              }
                              addr1943:
                              addr1944:
                              addr1945:
                              _loc15_ = §§pop();
                              if(_loc15_)
                              {
                                 if(!_loc43_)
                                 {
                                    addr1948:
                                    this._billboardGroup.sortChildren();
                                    if(_loc42_ || Boolean(param1))
                                    {
                                    }
                                 }
                                 addr1958:
                                 this.isoScene.render(true);
                              }
                              break;
                           }
                           addr1933:
                           break;
                        }
                        addr1811:
                        break;
                     }
                     addr1888:
                     §§goto(addr1933);
                  }
                  if(§§pop())
                  {
                     if(!(_loc43_ && Boolean(param1)))
                     {
                        §§push(0);
                        if(_loc42_ || Boolean(this))
                        {
                           _loc40_ = §§pop();
                           if(!_loc43_)
                           {
                              §§push(this._playfieldObjectsProxy);
                              if(!_loc43_)
                              {
                                 _loc41_ = §§pop().residentialList;
                                 while(true)
                                 {
                                    §§push(§§hasnext(_loc41_,_loc40_));
                                    if(_loc42_)
                                    {
                                       if(§§pop())
                                       {
                                          _loc36_ = §§nextvalue(_loc40_,_loc41_);
                                          _loc36_.residentialFieldObjectVo.setHasThisNeed(_loc12_.configPlayfieldItemVo.id,_loc13_);
                                          if(!_loc43_)
                                          {
                                             _loc36_.invalidateIconStateManager();
                                          }
                                          continue;
                                       }
                                       if(_loc42_)
                                       {
                                          if(_loc42_ || Boolean(param1))
                                          {
                                             if(_loc42_)
                                             {
                                                §§goto(addr1811);
                                             }
                                          }
                                          else
                                          {
                                             addr1850:
                                             §§push(this._playfieldObjectsProxy);
                                             if(_loc43_)
                                             {
                                                addr1900:
                                                _loc41_ = §§pop().needShopList;
                                             }
                                             loop14:
                                             while(true)
                                             {
                                                §§push(§§hasnext(_loc41_,_loc40_));
                                                addr1923:
                                                while(true)
                                                {
                                                   if(§§pop())
                                                   {
                                                      _loc39_ = §§nextvalue(_loc40_,_loc41_);
                                                      _loc39_.shopFieldObjectVo.setFulfillsThisNeed();
                                                      if(_loc42_ || Boolean(param1))
                                                      {
                                                         _loc39_.invalidateIconStateManager();
                                                      }
                                                      continue;
                                                   }
                                                   continue loop14;
                                                }
                                             }
                                          }
                                          §§goto(addr1948);
                                       }
                                       if(_loc42_ || Boolean(_loc3_))
                                       {
                                          §§goto(addr1933);
                                       }
                                       else
                                       {
                                          §§goto(addr1948);
                                       }
                                    }
                                    break;
                                 }
                                 loop17:
                                 while(true)
                                 {
                                    if(!§§pop())
                                    {
                                       if(!_loc43_)
                                       {
                                          addr1882:
                                          if(_loc42_)
                                          {
                                          }
                                          §§goto(addr1933);
                                       }
                                       §§goto(addr1925);
                                    }
                                    else
                                    {
                                       _loc38_ = §§nextvalue(_loc40_,_loc41_);
                                       _loc38_.residentialFieldObjectVo.setHasThisNeed();
                                       if(_loc42_ || Boolean(this))
                                       {
                                          _loc38_.invalidateIconStateManager();
                                       }
                                       while(true)
                                       {
                                          §§push(§§hasnext(_loc41_,_loc40_));
                                          if(!_loc43_)
                                          {
                                             continue loop17;
                                          }
                                          §§goto(addr1923);
                                       }
                                       addr1876:
                                    }
                                    §§goto(addr1924);
                                 }
                              }
                           }
                           else
                           {
                              addr1764:
                              §§push(this._playfieldObjectsProxy);
                              if(!_loc43_)
                              {
                                 _loc41_ = §§pop().needShopList;
                                 while(true)
                                 {
                                    §§push(§§hasnext(_loc41_,_loc40_));
                                    if(!_loc43_)
                                    {
                                       if(§§pop())
                                       {
                                          _loc37_ = §§nextvalue(_loc40_,_loc41_);
                                          _loc37_.shopFieldObjectVo.setFulfillsThisNeed(_loc12_ as ResidentialFieldObjectVo,_loc13_);
                                          if(!(_loc43_ && Boolean(_loc2_)))
                                          {
                                             _loc37_.invalidateIconStateManager();
                                          }
                                          continue;
                                       }
                                       if(_loc42_)
                                       {
                                          if(_loc42_)
                                          {
                                             if(!(_loc43_ && Boolean(this)))
                                             {
                                                §§goto(addr1811);
                                             }
                                             else
                                             {
                                                §§goto(addr1958);
                                             }
                                          }
                                          else
                                          {
                                             addr1898:
                                             §§goto(addr1900);
                                             §§push(this._playfieldObjectsProxy);
                                          }
                                       }
                                       else
                                       {
                                          §§goto(addr1882);
                                       }
                                    }
                                    break;
                                 }
                              }
                              §§goto(addr1923);
                           }
                           _loc41_ = §§pop().residentialList;
                           §§goto(addr1876);
                        }
                        else
                        {
                           addr1842:
                           _loc40_ = §§pop();
                           if(_loc42_ || Boolean(this))
                           {
                              §§goto(addr1850);
                           }
                        }
                        addr1885:
                        if(_loc42_)
                        {
                           §§goto(addr1888);
                        }
                     }
                  }
                  else
                  {
                     §§push(_loc12_ is ResidentialFieldObjectVo);
                     if(!_loc43_)
                     {
                        if(§§pop())
                        {
                           if(!(_loc43_ && Boolean(this)))
                           {
                              §§push(0);
                              if(!_loc43_)
                              {
                                 _loc40_ = §§pop();
                                 if(_loc42_)
                                 {
                                    §§goto(addr1764);
                                 }
                                 §§goto(addr1885);
                              }
                              §§goto(addr1925);
                           }
                           addr1890:
                           _loc40_ = §§pop();
                           if(_loc42_ || Boolean(this))
                           {
                              §§goto(addr1898);
                           }
                           §§goto(addr1925);
                        }
                        §§goto(addr1811);
                     }
                     else
                     {
                        §§goto(addr1943);
                     }
                  }
                  §§goto(addr1943);
               }
               addr1839:
               §§push(0);
               if(!_loc43_)
               {
                  §§goto(addr1842);
               }
               else
               {
                  §§goto(addr1890);
               }
            case 18:
               §§push(param1.getBody() as Boolean);
               if(_loc42_)
               {
                  §§push(§§pop());
                  if(!(_loc43_ && Boolean(this)))
                  {
                     _loc14_ = §§pop();
                     if(_loc43_)
                     {
                     }
                     §§goto(addr1943);
                  }
                  else
                  {
                     §§goto(addr1944);
                  }
               }
               if(§§pop())
               {
                  if(_loc42_ || Boolean(_loc3_))
                  {
                     §§goto(addr1839);
                  }
                  §§goto(addr1948);
               }
               else
               {
                  §§push(0);
               }
               §§goto(addr1890);
            case 19:
               §§push(true);
               if(_loc42_ || Boolean(param1))
               {
               }
               §§goto(addr1943);
         }
      }
      
      private function buildValidPlayfieldExpansions() : void
      {
         var _loc8_:Boolean = true;
         var _loc9_:Boolean = false;
         var _loc2_:ExpansionFieldObjectVo = null;
         var _loc3_:BgPrimitive = null;
         var _loc4_:IGameObjectVo = null;
         var _loc5_:Cuboid = null;
         var _loc1_:Vector.<ExpansionFieldObjectVo> = this._playfieldExpansionsProxy.validExpansionsInactive;
         for each(_loc2_ in _loc1_)
         {
            _loc3_ = new BgPrimitive();
            _loc4_ = ServerTagToClassSelector.getFieldObjectVoClassByTags(_loc2_.config,_loc2_.dimensions,this._timerProxy,this._gameConfigProxy,this._playfieldProxy);
            _loc5_ = _loc4_.matrix3dCoordinates as Cuboid;
            if(_loc8_ || Boolean(_loc1_))
            {
               _loc3_.setSize(_loc5_.width * this._playfieldProxy.tileSize,_loc5_.height * this._playfieldProxy.tileSize,0);
               if(_loc8_ || Boolean(this))
               {
               }
               addr162:
               this._playfieldObjectsProxy.addGameObjectByData(_loc4_);
               if(_loc8_)
               {
                  addr168:
                  sendNotification(ApplicationNotificationConstants.GENERATE_EXPANSION_GROUND,_loc3_);
               }
               continue;
            }
            _loc3_.moveTo(_loc5_.x * this._playfieldProxy.tileSize,_loc5_.y * this._playfieldProxy.tileSize,0);
            if(_loc9_)
            {
               continue;
            }
            _loc3_.strokes = [new Stroke(0,0,0)];
            if(_loc8_ || Boolean(_loc1_))
            {
               _loc3_.fills = [new SolidColorFill(1466372,0.2)];
               if(_loc9_)
               {
               }
               §§goto(addr162);
            }
            ExpansionFieldObjectVo(_loc4_).rollOverRect = _loc3_;
            if(!(_loc9_ && Boolean(_loc3_)))
            {
               §§goto(addr162);
            }
            §§goto(addr168);
         }
      }
      
      public function get isoScene() : IsoScene
      {
         return viewComponent as IsoScene;
      }
      
      public function get buildingFactory() : GameObjectFactory
      {
         return this._buildingFactory;
      }
      
      private function get eventProxy() : EventProxy
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc1_)
         {
            §§push(this._ePr);
            if(!_loc1_)
            {
               if(!§§pop())
               {
                  if(_loc2_)
                  {
                     this._ePr = facade.retrieveProxy(EventProxy.NAME) as EventProxy;
                  }
               }
            }
            §§goto(addr45);
         }
         addr45:
         this._ePr;
         return §§pop();
      }
      
      public function get securityGradeHeatMapGroup() : IsoGroup
      {
         return this._securityGradeHeatMapGroup;
      }
   }
}

