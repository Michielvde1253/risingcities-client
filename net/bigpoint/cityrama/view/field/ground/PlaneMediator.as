package net.bigpoint.cityrama.view.field.ground
{
   import as3isolib.display.IsoGroup;
   import as3isolib.display.primitive.IsoRectangle;
   import as3isolib.display.scene.IsoScene;
   import as3isolib.enum.IsoOrientation;
   import as3isolib.graphics.BitmapFill;
   import as3isolib.graphics.Stroke;
   import flash.geom.Matrix;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.model.common.Cuboid;
   import net.bigpoint.cityrama.model.field.PlayfieldExpansionsProxy;
   import net.bigpoint.cityrama.model.field.PlayfieldObjectsProxy;
   import net.bigpoint.cityrama.model.field.PlayfieldProxy;
   import net.bigpoint.cityrama.model.field.ground.GridProxy;
   import net.bigpoint.cityrama.model.field.ground.RestrictionProxy;
   import net.bigpoint.cityrama.model.field.ground.vo.PierObjectVo;
   import net.bigpoint.cityrama.model.field.ground.vo.PlaneObjectVo;
   import net.bigpoint.cityrama.model.field.interfaces.IGameObjectVo;
   import net.bigpoint.cityrama.model.field.interfaces.IPlaneObjectVo;
   import net.bigpoint.cityrama.model.field.vo.ExpansionFieldObjectVo;
   import net.bigpoint.cityrama.model.game.GameConfigProxy;
   import net.bigpoint.cityrama.model.horizon.vo.HorizionSettingsVo;
   import net.bigpoint.cityrama.model.preloader.FilePreloadServiceProxy;
   import net.bigpoint.cityrama.model.preloader.FileRuntimeLoadServiceProxy;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigGroundRestrictionDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigGroundRestrictionShapeDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigGroundRestrictionShapePointDTO;
   import net.bigpoint.cityrama.view.field.ground.ui.components.BgPrimitive;
   import net.bigpoint.cityrama.view.field.ground.ui.components.PierObject;
   import net.bigpoint.cityrama.view.field.ground.ui.components.PlaneGridView;
   import net.bigpoint.cityrama.view.field.ground.ui.components.PlaneObject;
   import net.bigpoint.cityrama.view.field.ground.ui.components.RestrictionGridView;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.ExpansionFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.factory.GameObjectFactory;
   import net.bigpoint.cityrama.view.field.ui.components.interfaces.IPlaneObject;
   import net.bigpoint.field3d.interfaces.IObject3D;
   import net.bigpoint.field3d.objects.SpriteObject3d;
   import net.bigpoint.util.Polygon;
   import net.bigpoint.util.as3isolib.SortedIsoGroup;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class PlaneMediator extends Mediator
   {
      public static const NAME:String = "PlaneMediator";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_)
      {
         NAME = "PlaneMediator";
      }
      
      private var _playfieldProxy:PlayfieldProxy;
      
      private var _playfieldObjectsProxy:PlayfieldObjectsProxy;
      
      private var _gridProxy:GridProxy;
      
      private var _playfieldExpansionsProxy:PlayfieldExpansionsProxy;
      
      private var _restrictionProxy:RestrictionProxy;
      
      private var _factory:GameObjectFactory;
      
      private var _itemPlacementPreviewGrid:PlaneGridView;
      
      private var _restrictionGridView:RestrictionGridView;
      
      private var _groundGroup:IsoGroup;
      
      private var _temporaryGroup:IsoGroup;
      
      private var _pierGroup:SortedIsoGroup;
      
      private var _restrictionGroup:IsoGroup;
      
      private var _inactiveFieldPartsGroup:IsoGroup;
      
      private var _expansionGrounds:Vector.<BgPrimitive>;
      
      private var _fieldGridGroup:IsoGroup;
      
      public function PlaneMediator(param1:String = null, param2:Object = null)
      {
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = true;
         if(!_loc6_)
         {
            super(param1,param2);
            if(_loc7_ || Boolean(param2))
            {
               this._playfieldProxy = facade.retrieveProxy(PlayfieldProxy.NAME) as PlayfieldProxy;
               if(!_loc6_)
               {
                  this._gridProxy = facade.retrieveProxy(GridProxy.NAME) as GridProxy;
                  if(!_loc6_)
                  {
                     this._playfieldObjectsProxy = facade.retrieveProxy(PlayfieldObjectsProxy.NAME) as PlayfieldObjectsProxy;
                     if(_loc6_)
                     {
                     }
                     addr72:
                     this._restrictionProxy = facade.retrieveProxy(RestrictionProxy.NAME) as RestrictionProxy;
                  }
               }
               addr80:
               var _loc3_:FilePreloadServiceProxy = facade.retrieveProxy(FilePreloadServiceProxy.NAME) as FilePreloadServiceProxy;
               var _loc4_:FileRuntimeLoadServiceProxy = facade.retrieveProxy(FileRuntimeLoadServiceProxy.NAME) as FileRuntimeLoadServiceProxy;
               var _loc5_:GameConfigProxy = facade.retrieveProxy(GameConfigProxy.NAME) as GameConfigProxy;
               if(!(_loc6_ && Boolean(this)))
               {
                  this._factory = new GameObjectFactory(_loc3_.service,_loc4_.service,_loc5_.config.tags);
                  if(!(_loc6_ && Boolean(param2)))
                  {
                     this._expansionGrounds = new Vector.<BgPrimitive>();
                     if(_loc7_)
                     {
                        this._restrictionGridView = new RestrictionGridView(this._playfieldProxy.tileSize,this._playfieldProxy.maxUsablePlayfieldSize);
                        if(!(_loc6_ && Boolean(param1)))
                        {
                           this._groundGroup = new IsoGroup();
                           if(!_loc6_)
                           {
                              §§push(this._groundGroup);
                              if(_loc7_ || Boolean(param1))
                              {
                                 §§pop().container.cacheAsBitmap = true;
                                 if(_loc7_ || Boolean(param1))
                                 {
                                 }
                              }
                              addr202:
                              §§pop().container.mouseChildren = true;
                              if(!(_loc6_ && Boolean(param2)))
                              {
                                 this._temporaryGroup = new IsoGroup();
                                 if(!(_loc6_ && Boolean(_loc3_)))
                                 {
                                    §§push(this._temporaryGroup);
                                    if(_loc7_ || Boolean(param1))
                                    {
                                       §§pop().container.cacheAsBitmap = true;
                                       if(_loc7_ || Boolean(param1))
                                       {
                                          §§push(this._temporaryGroup);
                                          if(_loc6_ && Boolean(_loc3_))
                                          {
                                          }
                                          addr258:
                                          §§pop().container.mouseChildren = false;
                                          if(_loc7_ || Boolean(param1))
                                          {
                                          }
                                          §§goto(addr383);
                                       }
                                       addr341:
                                       §§push(this._restrictionGroup);
                                       if(!_loc6_)
                                       {
                                          §§pop().container.mouseEnabled = false;
                                          if(_loc7_)
                                          {
                                             addr350:
                                             §§push(this._restrictionGroup);
                                             if(!_loc6_)
                                             {
                                                §§pop().container.mouseChildren = false;
                                                if(_loc7_ || Boolean(param2))
                                                {
                                                   §§push(this._restrictionGroup);
                                                }
                                                §§goto(addr383);
                                             }
                                          }
                                       }
                                       §§pop().addChild(this._restrictionGridView);
                                       if(_loc7_ || Boolean(param2))
                                       {
                                          addr383:
                                          this._fieldGridGroup = new IsoGroup();
                                          if(_loc7_)
                                          {
                                             this._inactiveFieldPartsGroup = new IsoGroup();
                                             if(_loc6_ && Boolean(param2))
                                             {
                                             }
                                             §§goto(addr406);
                                          }
                                          this.drawFieldGrid();
                                          if(_loc6_)
                                          {
                                          }
                                          §§goto(addr406);
                                       }
                                    }
                                    §§pop().container.mouseEnabled = false;
                                    if(_loc7_)
                                    {
                                       §§goto(addr258);
                                       §§push(this._temporaryGroup);
                                    }
                                    §§goto(addr341);
                                 }
                              }
                              this.addIsoGroups();
                              §§goto(addr406);
                           }
                        }
                        addr293:
                        §§push(this._pierGroup);
                        if(!(_loc6_ && Boolean(param2)))
                        {
                           addr302:
                           §§pop().container.mouseEnabled = true;
                           if(_loc7_ || Boolean(param1))
                           {
                              §§push(this._pierGroup);
                           }
                           §§goto(addr258);
                        }
                        §§pop().container.mouseChildren = true;
                        if(!_loc6_)
                        {
                           this._itemPlacementPreviewGrid = new PlaneGridView();
                           if(!(_loc6_ && Boolean(param1)))
                           {
                              §§goto(addr330);
                           }
                           §§goto(addr350);
                        }
                        §§goto(addr258);
                     }
                     §§push(this._groundGroup);
                     if(_loc7_)
                     {
                        §§pop().container.mouseEnabled = true;
                        if(_loc7_ || Boolean(param2))
                        {
                           §§push(this._groundGroup);
                        }
                        §§goto(addr258);
                     }
                     §§goto(addr202);
                  }
                  addr279:
                  §§push(this._pierGroup);
                  if(_loc7_ || Boolean(_loc3_))
                  {
                     §§pop().container.cacheAsBitmap = true;
                     if(_loc7_)
                     {
                        §§goto(addr293);
                     }
                     addr330:
                     this._restrictionGroup = new IsoGroup();
                     if(!(_loc6_ && Boolean(param1)))
                     {
                        §§goto(addr341);
                     }
                     addr406:
                     return;
                  }
                  §§goto(addr302);
               }
               this._pierGroup = new SortedIsoGroup();
               if(_loc7_ || Boolean(param1))
               {
                  §§goto(addr279);
               }
               §§goto(addr350);
            }
         }
         this._playfieldExpansionsProxy = facade.retrieveProxy(PlayfieldExpansionsProxy.NAME) as PlayfieldExpansionsProxy;
         if(!(_loc6_ && Boolean(_loc3_)))
         {
            §§goto(addr72);
         }
         §§goto(addr80);
      }
      
      private function drawFieldGrid() : void
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         var _loc1_:ExpansionFieldObjectVo = null;
         var _loc2_:IsoRectangle = null;
         if(_loc5_ || Boolean(_loc2_))
         {
            this._fieldGridGroup.removeAllChildren();
         }
         var _loc3_:int = 0;
         for each(_loc1_ in this._playfieldProxy.playfieldDTO.expansions)
         {
            _loc2_ = new IsoRectangle();
            if(_loc5_ || Boolean(_loc2_))
            {
               _loc2_.stroke = new Stroke(0,0,0);
               if(!_loc6_)
               {
                  _loc2_.fill = new BitmapFill(new PlacementGridTexture(),IsoOrientation.XY,new Matrix(1,0,0,1,this._playfieldProxy.tileSize,this._playfieldProxy.tileSize));
                  if(!(_loc5_ || Boolean(_loc3_)))
                  {
                     continue;
                  }
                  _loc2_.setSize(_loc1_.matrix3dCoordinates.width * this._playfieldProxy.tileSize,_loc1_.matrix3dCoordinates.height * this._playfieldProxy.tileSize,0);
                  if(_loc6_)
                  {
                     continue;
                  }
               }
               addr152:
               _loc2_.container.mouseEnabled = false;
               if(_loc5_ || Boolean(this))
               {
                  addr170:
                  this._fieldGridGroup.addChild(_loc2_);
               }
               continue;
            }
            _loc2_.moveTo(_loc1_.matrix3dCoordinates.x * this._playfieldProxy.tileSize,_loc1_.matrix3dCoordinates.y * this._playfieldProxy.tileSize,0);
            if(_loc6_ && Boolean(_loc1_))
            {
               continue;
            }
            _loc2_.container.mouseChildren = false;
            if(!(_loc6_ && Boolean(_loc1_)))
            {
               §§goto(addr152);
            }
            §§goto(addr170);
         }
         if(_loc5_)
         {
            this._fieldGridGroup.container.visible = this._gridProxy.tileGridVisiblity;
         }
      }
      
      public function resetGroups() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            this._inactiveFieldPartsGroup.removeAllChildren();
            if(_loc2_ && _loc1_)
            {
            }
            §§goto(addr37);
         }
         this._groundGroup.removeAllChildren();
         if(_loc1_)
         {
            addr37:
            this._temporaryGroup.removeAllChildren();
            if(_loc1_)
            {
               addr42:
               this._pierGroup.reset();
            }
            return;
         }
         §§goto(addr42);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [ApplicationNotificationConstants.GENERATE_EXPANSION_GROUND,ApplicationNotificationConstants.GROUND_ITEMGRID_CHANGE_COLOR,ApplicationNotificationConstants.GROUND_REDRAW_GROUNDOBJECT,ApplicationNotificationConstants.GROUND_ITEM_BUFFGRID_MOVE,ApplicationNotificationConstants.GROUND_FIELD_GRID_VISIBILITY_CHANGED,ApplicationNotificationConstants.GROUND_ITEM_GRID_VISIBILITY_CHANGED,ApplicationNotificationConstants.GROUND_ITEM_GRID_MOVE,ApplicationNotificationConstants.GROUND_ITEM_GRID_RESIZE,ApplicationNotificationConstants.GROUND_ITEM_STATE_CHANGED,ApplicationNotificationConstants.PLAYFIELD_ADD_ITEM,ApplicationNotificationConstants.PLAYFIELD_REMOVE_ITEM,ApplicationNotificationConstants.GROUND_MOVE_GROUND,ApplicationNotificationConstants.FIELD_ADD_TEMPORARY,ApplicationNotificationConstants.FIELD_REMOVE_TEMPORARY,ApplicationNotificationConstants.RESTRICTION_GRID_NEW_SOURCE,ApplicationNotificationConstants.RESTRICTION_GRID_VISIBILITY_CHANGED,ApplicationNotificationConstants.FIELD_GENERATED];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc15_:Boolean = false;
         var _loc16_:Boolean = true;
         var _loc2_:BgPrimitive = null;
         var _loc3_:PlaneObjectVo = null;
         var _loc4_:IPlaneObject = null;
         var _loc5_:IObject3D = null;
         var _loc6_:PlaneObject = null;
         var _loc7_:ExpansionFieldObject = null;
         var _loc8_:BgPrimitive = null;
         var _loc9_:PierObject = null;
         var _loc10_:IPlaneObject = null;
         var _loc11_:IPlaneObject = null;
         var _loc12_:IPlaneObject = null;
         var _loc13_:* = param1.getName();
         if(!_loc15_)
         {
            §§push(ApplicationNotificationConstants.GENERATE_EXPANSION_GROUND);
            if(_loc16_ || Boolean(this))
            {
               §§push(_loc13_);
               if(!(_loc15_ && Boolean(param1)))
               {
                  if(§§pop() === §§pop())
                  {
                     if(!(_loc15_ && Boolean(_loc2_)))
                     {
                        §§push(0);
                        if(!_loc16_)
                        {
                           addr1020:
                        }
                     }
                     else
                     {
                        addr993:
                        §§push(3);
                        if(!_loc15_)
                        {
                           addr996:
                        }
                        else
                        {
                           addr1183:
                        }
                     }
                  }
                  else
                  {
                     §§push(ApplicationNotificationConstants.GROUND_ITEM_GRID_RESIZE);
                     if(_loc16_)
                     {
                        §§push(_loc13_);
                        if(_loc16_ || Boolean(_loc2_))
                        {
                           if(§§pop() === §§pop())
                           {
                              if(_loc15_ && Boolean(_loc2_))
                              {
                                 addr1194:
                                 §§push(12);
                                 if(_loc16_)
                                 {
                                    addr1197:
                                 }
                                 else
                                 {
                                    addr1270:
                                 }
                              }
                           }
                           else
                           {
                              §§push(ApplicationNotificationConstants.GROUND_ITEM_GRID_VISIBILITY_CHANGED);
                              if(!_loc15_)
                              {
                                 §§push(_loc13_);
                                 if(_loc16_)
                                 {
                                    if(§§pop() === §§pop())
                                    {
                                       if(_loc16_)
                                       {
                                          §§push(2);
                                          if(_loc15_)
                                          {
                                          }
                                       }
                                       else
                                       {
                                          §§goto(addr993);
                                       }
                                       §§goto(addr996);
                                    }
                                    else
                                    {
                                       §§push(ApplicationNotificationConstants.GROUND_ITEM_GRID_MOVE);
                                       if(!(_loc15_ && Boolean(_loc3_)))
                                       {
                                          §§push(_loc13_);
                                          if(_loc16_ || Boolean(_loc3_))
                                          {
                                          }
                                          addr1215:
                                          if(§§pop() === §§pop())
                                          {
                                             if(!(_loc15_ && Boolean(this)))
                                             {
                                                addr1223:
                                                §§push(13);
                                                if(_loc16_ || Boolean(param1))
                                                {
                                                }
                                             }
                                          }
                                          else
                                          {
                                             addr1260:
                                             §§push(ApplicationNotificationConstants.RESTRICTION_GRID_NEW_SOURCE);
                                             if(_loc16_)
                                             {
                                                addr1236:
                                                §§push(_loc13_);
                                                if(_loc16_)
                                                {
                                                   addr1239:
                                                   if(§§pop() === §§pop())
                                                   {
                                                      if(!_loc15_)
                                                      {
                                                         addr1242:
                                                         §§push(14);
                                                         if(_loc16_ || Boolean(_loc2_))
                                                         {
                                                            addr1257:
                                                         }
                                                      }
                                                   }
                                                   else
                                                   {
                                                      §§push(ApplicationNotificationConstants.RESTRICTION_GRID_VISIBILITY_CHANGED);
                                                   }
                                                }
                                                addr1261:
                                                if(§§pop() !== §§pop())
                                                {
                                                   §§push(16);
                                                }
                                             }
                                             §§goto(addr1261);
                                             §§push(_loc13_);
                                          }
                                          §§push(15);
                                          if(_loc16_ || Boolean(_loc3_))
                                          {
                                             §§goto(addr1270);
                                          }
                                       }
                                       addr1044:
                                       §§push(_loc13_);
                                       if(_loc16_ || Boolean(_loc2_))
                                       {
                                       }
                                       addr1076:
                                       if(§§pop() === §§pop())
                                       {
                                          if(!(_loc15_ && Boolean(param1)))
                                          {
                                             §§push(7);
                                             if(!_loc16_)
                                             {
                                                §§goto(addr1270);
                                             }
                                          }
                                          else
                                          {
                                             addr1156:
                                             §§push(10);
                                             if(_loc15_)
                                             {
                                                §§goto(addr1197);
                                             }
                                          }
                                       }
                                       else
                                       {
                                          §§push(ApplicationNotificationConstants.PLAYFIELD_REMOVE_ITEM);
                                          if(!(_loc15_ && Boolean(_loc3_)))
                                          {
                                             §§push(_loc13_);
                                             if(_loc16_ || Boolean(this))
                                             {
                                                if(§§pop() === §§pop())
                                                {
                                                   if(!_loc15_)
                                                   {
                                                      §§push(8);
                                                      if(_loc15_)
                                                      {
                                                      }
                                                   }
                                                   else
                                                   {
                                                      addr1127:
                                                      §§push(9);
                                                      if(_loc15_ && Boolean(_loc3_))
                                                      {
                                                         §§goto(addr1183);
                                                      }
                                                      else
                                                      {
                                                         addr1135:
                                                      }
                                                   }
                                                }
                                                else
                                                {
                                                   §§push(ApplicationNotificationConstants.GROUND_FIELD_GRID_VISIBILITY_CHANGED);
                                                   if(!_loc15_)
                                                   {
                                                      addr1116:
                                                      §§push(_loc13_);
                                                      if(_loc16_)
                                                      {
                                                      }
                                                   }
                                                }
                                             }
                                             §§goto(addr1215);
                                          }
                                          §§goto(addr1260);
                                       }
                                    }
                                 }
                                 if(§§pop() === §§pop())
                                 {
                                    if(!(_loc15_ && Boolean(param1)))
                                    {
                                       §§push(6);
                                       if(!(_loc16_ || Boolean(_loc2_)))
                                       {
                                          §§goto(addr1270);
                                       }
                                       else
                                       {
                                          addr1068:
                                       }
                                    }
                                    else
                                    {
                                       §§goto(addr1242);
                                    }
                                 }
                                 else
                                 {
                                    §§push(ApplicationNotificationConstants.FIELD_GENERATED);
                                    if(!_loc15_)
                                    {
                                       §§push(_loc13_);
                                       if(!_loc15_)
                                       {
                                          §§goto(addr1076);
                                       }
                                    }
                                    addr1207:
                                    §§push(_loc13_);
                                    if(_loc16_ || Boolean(param1))
                                    {
                                       §§goto(addr1215);
                                    }
                                    §§goto(addr1261);
                                 }
                              }
                           }
                        }
                        if(§§pop() === §§pop())
                        {
                           if(!(_loc15_ && Boolean(this)))
                           {
                              §§goto(addr1127);
                           }
                        }
                        else
                        {
                           §§push(ApplicationNotificationConstants.GROUND_REDRAW_GROUNDOBJECT);
                           if(_loc16_ || Boolean(_loc2_))
                           {
                              addr1145:
                              §§push(_loc13_);
                              if(_loc16_ || Boolean(_loc3_))
                              {
                                 addr1153:
                                 if(§§pop() === §§pop())
                                 {
                                    if(!_loc15_)
                                    {
                                       §§goto(addr1156);
                                    }
                                    else
                                    {
                                       §§goto(addr1194);
                                    }
                                 }
                                 else
                                 {
                                    §§push(ApplicationNotificationConstants.GROUND_MOVE_GROUND);
                                    if(_loc16_ || Boolean(param1))
                                    {
                                    }
                                    §§goto(addr1260);
                                 }
                              }
                              §§goto(addr1261);
                           }
                           addr1188:
                           §§push(_loc13_);
                           if(!_loc15_)
                           {
                              if(§§pop() === §§pop())
                              {
                                 if(_loc16_)
                                 {
                                    §§goto(addr1194);
                                 }
                              }
                              else
                              {
                                 §§push(ApplicationNotificationConstants.FIELD_REMOVE_TEMPORARY);
                                 if(!(_loc15_ && Boolean(_loc3_)))
                                 {
                                    §§goto(addr1207);
                                 }
                                 §§goto(addr1236);
                              }
                           }
                           §§goto(addr1239);
                        }
                        §§goto(addr1215);
                     }
                     §§push(_loc13_);
                     if(!_loc15_)
                     {
                        if(§§pop() === §§pop())
                        {
                           if(!(_loc15_ && Boolean(_loc3_)))
                           {
                              addr1180:
                              §§push(11);
                              if(!_loc15_)
                              {
                                 §§goto(addr1183);
                              }
                              else
                              {
                                 §§goto(addr1197);
                              }
                           }
                        }
                        else
                        {
                           §§push(ApplicationNotificationConstants.FIELD_ADD_TEMPORARY);
                           if(!_loc15_)
                           {
                              §§goto(addr1188);
                           }
                           §§goto(addr1260);
                        }
                     }
                     §§goto(addr1215);
                  }
                  §§goto(addr1275);
               }
               if(§§pop() === §§pop())
               {
                  if(_loc16_)
                  {
                     §§goto(addr993);
                  }
                  else
                  {
                     §§goto(addr1127);
                  }
               }
               else
               {
                  §§push(ApplicationNotificationConstants.GROUND_ITEM_STATE_CHANGED);
                  if(_loc16_)
                  {
                  }
                  addr1025:
                  §§push(_loc13_);
                  if(_loc16_)
                  {
                     addr1028:
                     if(§§pop() === §§pop())
                     {
                        if(!_loc15_)
                        {
                           §§push(5);
                           if(_loc15_ && Boolean(_loc2_))
                           {
                              §§goto(addr1068);
                           }
                        }
                        else
                        {
                           §§goto(addr1180);
                        }
                     }
                     else
                     {
                        §§push(ApplicationNotificationConstants.PLAYFIELD_ADD_ITEM);
                        if(!_loc15_)
                        {
                           §§goto(addr1044);
                        }
                        §§goto(addr1145);
                     }
                  }
                  §§goto(addr1153);
               }
               §§goto(addr1275);
            }
            §§push(_loc13_);
            if(!(_loc15_ && Boolean(_loc3_)))
            {
               if(§§pop() === §§pop())
               {
                  if(!_loc15_)
                  {
                     §§push(4);
                     if(!(_loc15_ && Boolean(_loc2_)))
                     {
                        §§goto(addr1020);
                     }
                     else
                     {
                        §§goto(addr1257);
                     }
                  }
                  else
                  {
                     §§goto(addr1223);
                  }
               }
               else
               {
                  §§push(ApplicationNotificationConstants.GROUND_ITEMGRID_CHANGE_COLOR);
                  if(_loc16_)
                  {
                     §§goto(addr1025);
                  }
                  §§goto(addr1116);
               }
               §§goto(addr1275);
            }
            §§goto(addr1028);
         }
         §§push(1);
         if(!(_loc16_ || Boolean(_loc3_)))
         {
            §§goto(addr1135);
         }
         addr1275:
         switch(§§pop())
         {
            case 0:
               _loc2_ = param1.getBody() as BgPrimitive;
               if(_loc16_)
               {
                  §§push(this._inactiveFieldPartsGroup);
                  if(!_loc15_)
                  {
                     §§pop().container.mouseEnabled = false;
                     if(_loc15_)
                     {
                        addr182:
                        break;
                     }
                     §§push(this._inactiveFieldPartsGroup);
                  }
                  §§pop().addChild(_loc2_);
                  if(_loc16_ || Boolean(_loc3_))
                  {
                     this._expansionGrounds.push(_loc2_);
                     if(!(_loc15_ && Boolean(this)))
                     {
                        break;
                     }
                     addr231:
                     break;
                  }
                  addr151:
                  break;
               }
               addr392:
               _loc6_ = param1.getBody() as PlaneObject;
               if(_loc16_)
               {
                  this._groundGroup.removeChild(_loc6_);
                  if(_loc15_ && Boolean(param1))
                  {
                  }
                  addr415:
                  §§push(param1.getBody() is ExpansionFieldObject);
                  if(!_loc15_)
                  {
                     addr421:
                     if(§§pop())
                     {
                        if(!(_loc15_ && Boolean(this)))
                        {
                           addr429:
                           _loc7_ = ExpansionFieldObject(param1.getBody());
                           if(_loc16_ || Boolean(this))
                           {
                              _loc13_ = 0;
                              if(_loc16_)
                              {
                                 for each(_loc8_ in this._expansionGrounds)
                                 {
                                    if(_loc8_.x == _loc7_.billboardObjectVo.matrix3dCoordinates.x * this._playfieldProxy.tileSize)
                                    {
                                       if(_loc16_ || Boolean(_loc3_))
                                       {
                                          if(_loc8_.y != _loc7_.billboardObjectVo.matrix3dCoordinates.y * this._playfieldProxy.tileSize)
                                          {
                                             continue;
                                          }
                                          if(_loc15_)
                                          {
                                             continue;
                                          }
                                       }
                                       this._inactiveFieldPartsGroup.removeChild(_loc8_);
                                    }
                                 }
                              }
                              if(_loc15_)
                              {
                              }
                           }
                           this.drawFieldGrid();
                        }
                        addr893:
                        break;
                     }
                     §§push(param1.getBody() is PierObject);
                     if(!_loc15_)
                     {
                        if(§§pop())
                        {
                           if(_loc16_ || Boolean(param1))
                           {
                              addr514:
                              _loc9_ = param1.getBody() as PierObject;
                              if(!(_loc15_ && Boolean(this)))
                              {
                                 this._pierGroup.removeChild(_loc9_);
                                 if(_loc16_ || Boolean(_loc3_))
                                 {
                                    this._playfieldObjectsProxy.removeObjectFromObjectList(_loc9_);
                                 }
                              }
                           }
                           else
                           {
                              addr859:
                              §§push(this._restrictionGridView);
                              if(_loc16_ || Boolean(_loc2_))
                              {
                                 addr868:
                                 §§push(this._restrictionProxy);
                                 if(_loc16_)
                                 {
                                    §§pop().setSource(§§pop().restrictionGridSource);
                                    if(_loc16_)
                                    {
                                       addr876:
                                       this.createRestrictionMatrixAndDrawFieldGrid();
                                       if(_loc16_ || Boolean(this))
                                       {
                                       }
                                    }
                                 }
                                 §§goto(addr893);
                              }
                              else
                              {
                                 addr889:
                                 §§push(this._restrictionProxy);
                              }
                              §§pop().visible = §§pop().restrictionGridVisibility;
                              §§goto(addr893);
                           }
                        }
                        break;
                     }
                     addr885:
                     break;
                  }
                  addr571:
                  if(§§pop())
                  {
                     if(_loc16_)
                     {
                        addr574:
                        (param1.getBody() as PlaneObject).redraw();
                        if(_loc15_)
                        {
                           §§goto(addr885);
                        }
                     }
                     else
                     {
                        addr661:
                        _loc11_ = param1.getBody() as IPlaneObject;
                        if(_loc16_ || Boolean(_loc3_))
                        {
                           §§push(this._temporaryGroup);
                           if(!(_loc15_ && Boolean(this)))
                           {
                              §§pop().container.mouseEnabled = false;
                              if(!(_loc15_ && Boolean(_loc3_)))
                              {
                                 §§push(this._temporaryGroup);
                                 if(!_loc15_)
                                 {
                                    §§pop().container.mouseChildren = false;
                                    if(_loc16_ || Boolean(_loc2_))
                                    {
                                       if(_loc11_ is PierObject)
                                       {
                                          if(_loc16_)
                                          {
                                          }
                                       }
                                       else
                                       {
                                          §§push(this._temporaryGroup);
                                       }
                                    }
                                    addr766:
                                    break;
                                    addr749:
                                 }
                                 addr752:
                                 §§pop().addChild(_loc11_ as IsoRectangle);
                                 if(_loc15_)
                                 {
                                 }
                                 §§goto(addr766);
                              }
                              _loc11_.moveTo(_loc11_.objectVo.matrix3dCoordinates.x * this._playfieldProxy.tileSize,_loc11_.objectVo.matrix3dCoordinates.y * this._playfieldProxy.tileSize,1);
                              if(_loc16_ || Boolean(_loc2_))
                              {
                                 §§push(this._temporaryGroup);
                                 if(!_loc16_)
                                 {
                                    §§goto(addr752);
                                 }
                              }
                              §§goto(addr766);
                           }
                           §§pop().addChild(_loc11_ as PierObject);
                           if(!_loc15_)
                           {
                              §§goto(addr749);
                           }
                           §§goto(addr766);
                        }
                        (_loc11_ as PlaneObject).fill = (_loc11_ as PlaneObject).standardFill;
                        §§goto(addr766);
                     }
                  }
                  break;
               }
               this._playfieldObjectsProxy.removeObjectFromObjectList(_loc6_);
               §§goto(addr415);
               break;
            case 1:
               §§push(this._itemPlacementPreviewGrid);
               if(_loc16_ || Boolean(_loc2_))
               {
                  §§push(this._gridProxy);
                  if(_loc16_)
                  {
                     §§push(§§pop().selectedCuboid);
                     if(_loc16_ || Boolean(_loc3_))
                     {
                        §§pop().setGridSize(§§pop().width,this._gridProxy.selectedCuboid.height,this._playfieldProxy.tileSize);
                        if(!(_loc15_ && Boolean(param1)))
                        {
                           break;
                        }
                     }
                  }
                  else
                  {
                     addr159:
                     §§push(§§pop().selectedCuboid);
                  }
                  §§pop().moveTo(§§pop().x * this._playfieldProxy.tileSize,this._gridProxy.selectedCuboid.y * this._playfieldProxy.tileSize,1);
                  if(_loc16_ || Boolean(param1))
                  {
                     §§goto(addr182);
                  }
                  else
                  {
                     addr775:
                     _loc12_ = param1.getBody() as IPlaneObject;
                     if(_loc12_ is IsoRectangle)
                     {
                        if(!(_loc15_ && Boolean(param1)))
                        {
                           §§push(this._temporaryGroup);
                           if(_loc16_ || Boolean(_loc3_))
                           {
                              §§pop().removeChild(_loc12_ as IsoRectangle);
                              if(!_loc15_)
                              {
                                 addr823:
                                 §§push(this._temporaryGroup);
                                 if(_loc16_ || Boolean(param1))
                                 {
                                 }
                                 addr839:
                                 §§pop().container.mouseChildren = true;
                              }
                              addr837:
                              §§goto(addr839);
                              §§push(this._temporaryGroup);
                           }
                           else
                           {
                              addr817:
                              §§pop().removeChild(_loc12_ as SpriteObject3d);
                              if(_loc16_)
                              {
                                 §§goto(addr823);
                              }
                           }
                        }
                        addr842:
                        break;
                     }
                     §§push(this._temporaryGroup);
                     if(!(_loc15_ && Boolean(param1)))
                     {
                        §§goto(addr817);
                     }
                     §§pop().container.mouseEnabled = true;
                     if(_loc16_)
                     {
                        §§goto(addr837);
                     }
                     §§goto(addr842);
                  }
               }
               else
               {
                  addr240:
                  §§pop().color = uint(param1.getBody());
                  if(!(_loc16_ || Boolean(this)))
                  {
                     §§goto(addr876);
                  }
               }
               addr252:
               break;
            case 2:
               §§push(this._itemPlacementPreviewGrid);
               if(!(_loc15_ && Boolean(_loc3_)))
               {
                  §§push(this._gridProxy);
                  if(_loc16_ || Boolean(_loc3_))
                  {
                     §§pop().visible = §§pop().itemGridVisiblity;
                     if(!_loc15_)
                     {
                        §§goto(addr151);
                     }
                     else
                     {
                        §§goto(addr514);
                     }
                  }
               }
               else
               {
                  addr157:
                  §§push(this._gridProxy);
               }
               §§goto(addr159);
            case 3:
               §§push(this._itemPlacementPreviewGrid);
               if(!_loc15_)
               {
                  §§goto(addr157);
               }
               else
               {
                  §§goto(addr240);
               }
            case 4:
               §§push(this._gridProxy.selectedRectangleIsFree);
               if(_loc16_)
               {
                  if(§§pop())
                  {
                     if(_loc16_)
                     {
                        §§push(this._itemPlacementPreviewGrid);
                        if(_loc16_ || Boolean(this))
                        {
                           §§push(65280);
                           if(_loc16_ || Boolean(this))
                           {
                              §§pop().color = §§pop();
                              if(_loc15_ && Boolean(_loc2_))
                              {
                                 addr597:
                                 _loc10_ = IPlaneObject(param1.getBody());
                                 _loc10_.moveTo(_loc10_.objectVo.matrix3dCoordinates.x * this._playfieldProxy.tileSize,_loc10_.objectVo.matrix3dCoordinates.y * this._playfieldProxy.tileSize,0);
                                 if(!(_loc15_ && Boolean(_loc2_)))
                                 {
                                    _loc10_.container.visible = true;
                                 }
                              }
                           }
                           §§goto(addr231);
                        }
                        addr223:
                        §§pop().color = §§pop();
                        if(_loc16_ || Boolean(_loc2_))
                        {
                           §§goto(addr231);
                        }
                     }
                     else
                     {
                        §§goto(addr392);
                     }
                  }
                  else
                  {
                     §§push(this._itemPlacementPreviewGrid);
                     if(!_loc16_)
                     {
                        §§goto(addr240);
                     }
                  }
                  §§goto(addr885);
                  §§push(16711680);
               }
               else
               {
                  addr589:
                  if(§§pop())
                  {
                     if(_loc16_ || Boolean(_loc2_))
                     {
                        §§goto(addr597);
                     }
                     else
                     {
                        §§goto(addr893);
                     }
                  }
               }
               break;
            case 5:
               if(param1.getBody())
               {
                  if(_loc16_)
                  {
                     §§goto(addr240);
                     §§push(this._itemPlacementPreviewGrid);
                  }
                  else
                  {
                     §§goto(addr415);
                  }
               }
               §§goto(addr252);
            case 6:
               §§push(param1.getBody() is PlaneObjectVo);
               if(!(_loc15_ && Boolean(_loc3_)))
               {
                  if(§§pop())
                  {
                     if(_loc16_ || Boolean(this))
                     {
                        _loc3_ = param1.getBody() as PlaneObjectVo;
                        _loc4_ = this._factory.getPlane(_loc3_);
                        if(!_loc15_)
                        {
                           if(_loc3_ is PierObjectVo)
                           {
                              if(!(_loc15_ && Boolean(_loc2_)))
                              {
                                 _loc5_ = _loc4_ as IObject3D;
                                 _loc5_.setSize(_loc3_.matrix3dCoordinates.width * this._playfieldProxy.tileSize,_loc3_.matrix3dCoordinates.height * this._playfieldProxy.tileSize,1);
                                 if(_loc16_)
                                 {
                                    _loc5_.moveTo(_loc3_.matrix3dCoordinates.x * this._playfieldProxy.tileSize,_loc3_.matrix3dCoordinates.y * this._playfieldProxy.tileSize,1);
                                    if(_loc16_)
                                    {
                                       this._pierGroup.addChild(_loc4_ as PierObject);
                                       if(_loc16_ || Boolean(_loc3_))
                                       {
                                       }
                                    }
                                 }
                              }
                           }
                           else
                           {
                              this._groundGroup.addChild(_loc4_ as IsoRectangle);
                           }
                        }
                        this._playfieldObjectsProxy.addObjectToObjectList(_loc4_);
                     }
                     else
                     {
                        §§goto(addr574);
                     }
                  }
                  break;
               }
               §§goto(addr421);
               §§goto(addr415);
            case 7:
               this.drawFieldGrid();
               if(_loc16_ || Boolean(_loc3_))
               {
                  break;
               }
               §§goto(addr429);
               break;
            case 8:
               §§push(param1.getBody() is PlaneObject);
               if(_loc16_)
               {
                  if(§§pop())
                  {
                     if(_loc16_ || Boolean(_loc3_))
                     {
                        §§goto(addr392);
                     }
                     §§goto(addr893);
                  }
                  §§goto(addr415);
               }
               §§goto(addr421);
            case 9:
               this._fieldGridGroup.container.visible = this._gridProxy.tileGridVisiblity;
               if(!(_loc15_ && Boolean(this)))
               {
                  break;
               }
               §§goto(addr597);
               break;
            case 10:
               §§push(param1.getBody() is PlaneObject);
               if(_loc16_ || Boolean(param1))
               {
                  §§goto(addr571);
               }
               else
               {
                  addr653:
                  if(§§pop())
                  {
                     if(_loc16_ || Boolean(this))
                     {
                        §§goto(addr661);
                     }
                     else
                     {
                        §§goto(addr421);
                     }
                  }
               }
               §§goto(addr766);
            case 11:
               §§push(param1.getBody() is IPlaneObject);
               if(!_loc15_)
               {
                  §§goto(addr589);
               }
               else
               {
                  §§goto(addr653);
               }
            case 12:
               §§push(param1.getBody() is IPlaneObject);
               if(!(_loc15_ && Boolean(_loc3_)))
               {
                  §§goto(addr653);
               }
               else
               {
                  addr772:
                  if(§§pop())
                  {
                     if(_loc16_)
                     {
                        §§goto(addr775);
                     }
                     else
                     {
                        §§goto(addr893);
                     }
                  }
                  §§goto(addr842);
               }
            case 13:
               §§goto(addr772);
               §§push(param1.getBody() is IPlaneObject);
            case 14:
               §§push(this._restrictionGridView);
               if(!_loc15_)
               {
                  §§pop().maxSize = this._playfieldProxy.maxUsablePlayfieldSize;
                  if(_loc16_ || Boolean(_loc2_))
                  {
                     §§goto(addr859);
                  }
                  §§goto(addr421);
               }
               §§goto(addr868);
            case 15:
               §§goto(addr889);
               §§push(this._restrictionGridView);
         }
      }
      
      private function createRestrictionMatrixAndDrawFieldGrid() : void
      {
         var _loc20_:Boolean = false;
         var _loc21_:Boolean = true;
         var _loc3_:ConfigGroundRestrictionDTO = null;
         var _loc4_:ConfigGroundRestrictionDTO = null;
         var _loc5_:* = 0;
         var _loc6_:* = 0;
         var _loc7_:ConfigGroundRestrictionShapeDTO = null;
         var _loc8_:Array = null;
         var _loc9_:ConfigGroundRestrictionShapePointDTO = null;
         var _loc10_:Polygon = null;
         var _loc11_:* = 0;
         var _loc12_:* = 0;
         var _loc13_:IGameObjectVo = null;
         var _loc1_:Array = new Array();
         var _loc2_:Number = HorizionSettingsVo.playfieldYOffset(this._playfieldProxy.config.id);
         loop0:
         for each(_loc3_ in this._restrictionProxy.restrictionGridSource)
         {
            if(_loc21_ || Boolean(_loc3_))
            {
               §§push(_loc3_.whiteList);
               if(_loc21_)
               {
                  if(!§§pop())
                  {
                     continue;
                  }
                  if(_loc21_ || Boolean(_loc1_))
                  {
                     §§push(0);
                     if(!_loc20_)
                     {
                        _loc5_ = §§pop();
                        if(_loc21_)
                        {
                           loop3:
                           while(true)
                           {
                              §§push(_loc5_);
                              addr178:
                              loop4:
                              while(true)
                              {
                                 §§push(this._playfieldProxy);
                                 loop5:
                                 while(§§pop() < §§pop().maxPlayFieldSize.width)
                                 {
                                    §§push(0);
                                    if(_loc20_ && Boolean(_loc2_))
                                    {
                                    }
                                    while(true)
                                    {
                                       §§push(this._playfieldProxy);
                                       if(_loc20_ && Boolean(this))
                                       {
                                          continue loop5;
                                       }
                                       if(§§pop() < §§pop().maxPlayFieldSize.height)
                                       {
                                          break loop3;
                                       }
                                       if(_loc20_)
                                       {
                                          break loop4;
                                       }
                                       while(true)
                                       {
                                          _loc5_++;
                                          if(!_loc20_)
                                          {
                                             break loop4;
                                          }
                                          break;
                                       }
                                    }
                                 }
                                 break loop0;
                              }
                           }
                           addr177:
                           §§push(this.isOutsideActivePlayfield(new Point(_loc5_,_loc6_)));
                           addr177:
                        }
                     }
                     while(true)
                     {
                        _loc6_ = §§pop();
                        if(_loc20_ && Boolean(_loc2_))
                        {
                        }
                        §§goto(addr177);
                     }
                  }
                  while(true)
                  {
                     this._restrictionGridView.addTile(_loc5_,_loc6_ - _loc2_,RestrictionGridView.RED);
                     if(_loc21_ || Boolean(_loc3_))
                     {
                        while(true)
                        {
                           _loc6_++;
                           if(_loc21_ || Boolean(this))
                           {
                              while(true)
                              {
                                 §§push(_loc6_);
                                 if(!(_loc20_ && Boolean(this)))
                                 {
                                    §§goto(addr160);
                                 }
                                 §§goto(addr178);
                              }
                              addr152:
                           }
                           §§goto(addr177);
                        }
                        addr144:
                     }
                     §§goto(addr174);
                  }
                  addr128:
               }
               while(true)
               {
                  if(!§§pop())
                  {
                     if(_loc21_ || Boolean(_loc2_))
                     {
                        §§goto(addr128);
                     }
                     §§goto(addr177);
                  }
                  §§goto(addr144);
               }
            }
            while(true)
            {
               §§goto(addr152);
            }
         }
         if(_loc21_ || Boolean(_loc3_))
         {
            if(!_loc20_)
            {
               var _loc14_:int = 0;
               if(!(_loc20_ && Boolean(_loc2_)))
               {
                  for each(_loc4_ in this._restrictionProxy.restrictionGridSource)
                  {
                     if(_loc21_)
                     {
                        var _loc16_:int = 0;
                        if(!_loc20_)
                        {
                           loop13:
                           for each(_loc7_ in _loc4_.configGroundRestrictionShapes)
                           {
                              _loc8_ = new Array();
                              if(!(_loc20_ && Boolean(_loc1_)))
                              {
                                 var _loc18_:int = 0;
                                 if(_loc21_)
                                 {
                                    for each(_loc9_ in _loc7_.shapePoints)
                                    {
                                       if(!(_loc20_ && Boolean(_loc2_)))
                                       {
                                          _loc8_.push(_loc9_);
                                       }
                                    }
                                 }
                                 if(_loc20_ && Boolean(_loc3_))
                                 {
                                 }
                                 addr288:
                                 _loc10_ = new Polygon(_loc8_);
                                 if(!(_loc20_ && Boolean(_loc2_)))
                                 {
                                    §§push(0);
                                    if(_loc21_ || Boolean(this))
                                    {
                                       _loc11_ = §§pop();
                                       if(_loc20_ && Boolean(_loc1_))
                                       {
                                       }
                                       loop15:
                                       while(true)
                                       {
                                          loop16:
                                          while(true)
                                          {
                                             §§push(_loc12_);
                                             if(!(_loc20_ && Boolean(_loc2_)))
                                             {
                                                §§push(this._playfieldProxy);
                                                if(_loc21_)
                                                {
                                                   if(§§pop() >= §§pop().maxPlayFieldSize.height)
                                                   {
                                                      if(_loc21_ || Boolean(_loc2_))
                                                      {
                                                         addr852:
                                                         do
                                                         {
                                                            _loc11_++;
                                                         }
                                                         while(!(_loc20_ && Boolean(_loc1_)));
                                                         
                                                         continue loop13;
                                                         addr852:
                                                      }
                                                   }
                                                   else
                                                   {
                                                      if(!_loc1_[_loc11_][_loc12_])
                                                      {
                                                         if(!(_loc20_ && Boolean(_loc3_)))
                                                         {
                                                            _loc1_[_loc11_][_loc12_] = {
                                                               "normal":true,
                                                               "blacklist":false,
                                                               "whitelist":false
                                                            };
                                                            if(_loc21_)
                                                            {
                                                            }
                                                            addr485:
                                                            if(this._restrictionProxy.restrictionItem != null)
                                                            {
                                                               if(!_loc20_)
                                                               {
                                                                  addr731:
                                                                  §§push(this._playfieldObjectsProxy);
                                                                  if(!_loc20_)
                                                                  {
                                                                     §§push(§§pop().isOwnPosition(new Cuboid(_loc11_,_loc12_,1,1,1,2),this._restrictionProxy.restrictionItem));
                                                                     if(_loc21_ || Boolean(_loc2_))
                                                                     {
                                                                        if(!§§pop())
                                                                        {
                                                                           addr813:
                                                                           if(_loc21_ || Boolean(this))
                                                                           {
                                                                           }
                                                                           loop20:
                                                                           while(true)
                                                                           {
                                                                              _loc1_[_loc11_][_loc12_].normal = false;
                                                                              if(_loc21_ || Boolean(_loc1_))
                                                                              {
                                                                                 addr827:
                                                                                 while(true)
                                                                                 {
                                                                                    _loc12_++;
                                                                                    if(_loc21_)
                                                                                    {
                                                                                       break;
                                                                                    }
                                                                                    continue loop20;
                                                                                 }
                                                                                 continue loop16;
                                                                                 addr827:
                                                                              }
                                                                              §§goto(addr852);
                                                                           }
                                                                           addr813:
                                                                        }
                                                                        else
                                                                        {
                                                                           §§push(this._restrictionGridView);
                                                                           if(_loc21_ || Boolean(this))
                                                                           {
                                                                              §§push(_loc11_);
                                                                              if(_loc21_)
                                                                              {
                                                                                 §§push(_loc12_);
                                                                                 if(_loc21_)
                                                                                 {
                                                                                    §§push(_loc2_);
                                                                                    if(_loc21_ || Boolean(_loc3_))
                                                                                    {
                                                                                       addr590:
                                                                                       §§push(§§pop() - §§pop());
                                                                                       if(_loc21_)
                                                                                       {
                                                                                          §§push(RestrictionGridView.GREEN);
                                                                                          if(!_loc20_)
                                                                                          {
                                                                                             §§pop().addTile(§§pop(),§§pop(),§§pop());
                                                                                             if(_loc21_ || Boolean(_loc2_))
                                                                                             {
                                                                                                addr605:
                                                                                                while(true)
                                                                                                {
                                                                                                }
                                                                                                addr605:
                                                                                             }
                                                                                             §§goto(addr813);
                                                                                          }
                                                                                          §§goto(addr827);
                                                                                       }
                                                                                       addr767:
                                                                                       §§pop().addTile(§§pop(),§§pop(),§§pop());
                                                                                       if(_loc21_)
                                                                                       {
                                                                                       }
                                                                                       §§goto(addr827);
                                                                                    }
                                                                                    addr763:
                                                                                    §§push(RestrictionGridView.RED);
                                                                                    if(_loc21_)
                                                                                    {
                                                                                       §§goto(addr767);
                                                                                    }
                                                                                    else
                                                                                    {
                                                                                       addr779:
                                                                                       §§pop().addTile(§§pop(),§§pop(),§§pop());
                                                                                       if(!_loc21_)
                                                                                       {
                                                                                          continue loop13;
                                                                                       }
                                                                                    }
                                                                                 }
                                                                                 addr760:
                                                                                 §§push(§§pop() - §§pop());
                                                                                 if(_loc21_)
                                                                                 {
                                                                                    §§goto(addr763);
                                                                                 }
                                                                                 else
                                                                                 {
                                                                                    addr777:
                                                                                    §§push(RestrictionGridView.GREEN);
                                                                                 }
                                                                                 §§goto(addr779);
                                                                              }
                                                                              addr757:
                                                                              §§push(_loc2_);
                                                                              if(_loc21_)
                                                                              {
                                                                                 §§goto(addr760);
                                                                              }
                                                                              else
                                                                              {
                                                                                 addr776:
                                                                                 §§push(§§pop() - §§pop());
                                                                              }
                                                                              §§goto(addr777);
                                                                           }
                                                                           else
                                                                           {
                                                                              addr746:
                                                                              §§push(_loc11_);
                                                                              if(_loc21_ || Boolean(_loc3_))
                                                                              {
                                                                              }
                                                                              addr775:
                                                                              §§goto(addr776);
                                                                              §§push(_loc2_);
                                                                           }
                                                                           addr754:
                                                                           §§push(_loc12_);
                                                                           if(!_loc20_)
                                                                           {
                                                                              §§goto(addr757);
                                                                           }
                                                                           else
                                                                           {
                                                                              §§goto(addr775);
                                                                           }
                                                                        }
                                                                        addr774:
                                                                        §§goto(addr775);
                                                                        §§push(_loc12_);
                                                                     }
                                                                     else
                                                                     {
                                                                        addr734:
                                                                        if(§§pop())
                                                                        {
                                                                           if(_loc21_ || Boolean(_loc3_))
                                                                           {
                                                                              §§push(this._restrictionGridView);
                                                                              if(!_loc20_)
                                                                              {
                                                                                 §§goto(addr746);
                                                                              }
                                                                              §§goto(addr774);
                                                                           }
                                                                        }
                                                                        else
                                                                        {
                                                                           §§push(this._restrictionGridView);
                                                                        }
                                                                     }
                                                                     addr773:
                                                                     §§goto(addr774);
                                                                     §§push(_loc11_);
                                                                  }
                                                                  while(true)
                                                                  {
                                                                  }
                                                                  addr731:
                                                               }
                                                               addr523:
                                                               §§push(this._restrictionGridView);
                                                               if(!(_loc20_ && Boolean(_loc2_)))
                                                               {
                                                                  addr532:
                                                                  §§push(_loc11_);
                                                                  if(_loc21_ || Boolean(this))
                                                                  {
                                                                     addr540:
                                                                     §§push(_loc12_);
                                                                     if(_loc21_ || Boolean(_loc2_))
                                                                     {
                                                                        §§push(_loc2_);
                                                                        if(!_loc20_)
                                                                        {
                                                                           §§push(§§pop() - §§pop());
                                                                           if(_loc21_ || Boolean(_loc3_))
                                                                           {
                                                                              §§push(RestrictionGridView.RED);
                                                                              if(!_loc20_)
                                                                              {
                                                                                 §§pop().addTile(§§pop(),§§pop(),§§pop());
                                                                                 if(_loc20_)
                                                                                 {
                                                                                    continue;
                                                                                 }
                                                                                 addr566:
                                                                                 while(true)
                                                                                 {
                                                                                    §§goto(addr605);
                                                                                 }
                                                                                 addr566:
                                                                              }
                                                                           }
                                                                        }
                                                                        else
                                                                        {
                                                                           §§goto(addr590);
                                                                        }
                                                                        §§goto(addr779);
                                                                     }
                                                                     §§goto(addr777);
                                                                  }
                                                                  else
                                                                  {
                                                                     §§goto(addr754);
                                                                  }
                                                               }
                                                               else
                                                               {
                                                                  §§goto(addr773);
                                                               }
                                                               §§goto(addr746);
                                                            }
                                                            else
                                                            {
                                                               §§push(this._playfieldObjectsProxy);
                                                            }
                                                            addr608:
                                                            _loc13_ = §§pop().getGameObjectByCuboid(new Cuboid(_loc11_,_loc12_,1,1,1,2));
                                                            if(!_loc20_)
                                                            {
                                                               §§push(this._restrictionProxy.ignoreStreets);
                                                               if(_loc21_)
                                                               {
                                                                  §§push(§§pop());
                                                                  if(!(_loc20_ && Boolean(this)))
                                                                  {
                                                                     §§push(§§pop());
                                                                     if(!_loc20_)
                                                                     {
                                                                        if(§§pop())
                                                                        {
                                                                           if(_loc21_)
                                                                           {
                                                                           }
                                                                           addr684:
                                                                           addr685:
                                                                           if(!§§pop())
                                                                           {
                                                                              if(_loc20_)
                                                                              {
                                                                              }
                                                                              addr721:
                                                                              §§goto(addr731);
                                                                           }
                                                                           else
                                                                           {
                                                                              §§push(this._restrictionGridView);
                                                                           }
                                                                           §§pop().addTile(_loc11_,_loc12_ - _loc2_,RestrictionGridView.RED);
                                                                           §§goto(addr731);
                                                                        }
                                                                     }
                                                                     addr659:
                                                                     if(§§pop())
                                                                     {
                                                                        if(_loc21_ || Boolean(_loc3_))
                                                                        {
                                                                           addr667:
                                                                           §§pop();
                                                                           if(!(_loc20_ && Boolean(_loc2_)))
                                                                           {
                                                                              §§push(_loc4_.blackList);
                                                                              if(!(_loc20_ && Boolean(_loc3_)))
                                                                              {
                                                                                 §§goto(addr684);
                                                                              }
                                                                           }
                                                                           §§goto(addr731);
                                                                        }
                                                                     }
                                                                     §§goto(addr685);
                                                                  }
                                                                  addr658:
                                                                  §§goto(addr659);
                                                                  §§push(§§pop());
                                                               }
                                                               §§pop();
                                                               if(_loc21_ || Boolean(_loc1_))
                                                               {
                                                                  §§push(_loc13_ is IPlaneObjectVo);
                                                                  if(!(_loc20_ && Boolean(_loc2_)))
                                                                  {
                                                                     §§goto(addr658);
                                                                  }
                                                                  §§goto(addr667);
                                                               }
                                                            }
                                                            §§push(this._restrictionGridView);
                                                            if(!_loc20_)
                                                            {
                                                               §§push(_loc11_);
                                                               if(!_loc20_)
                                                               {
                                                                  §§push(_loc12_);
                                                                  if(!(_loc20_ && Boolean(_loc3_)))
                                                                  {
                                                                     §§push(_loc2_);
                                                                     if(_loc21_)
                                                                     {
                                                                        §§push(§§pop() - §§pop());
                                                                        if(_loc21_)
                                                                        {
                                                                           §§push(RestrictionGridView.GREEN);
                                                                           if(_loc21_ || Boolean(_loc2_))
                                                                           {
                                                                              §§pop().addTile(§§pop(),§§pop(),§§pop());
                                                                              if(_loc21_)
                                                                              {
                                                                                 §§goto(addr721);
                                                                              }
                                                                           }
                                                                           §§goto(addr731);
                                                                        }
                                                                     }
                                                                  }
                                                               }
                                                            }
                                                            §§goto(addr684);
                                                         }
                                                         while(true)
                                                         {
                                                            _loc1_[_loc11_][_loc12_].whitelist = !_loc4_.blackList;
                                                            if(!(_loc20_ && Boolean(_loc3_)))
                                                            {
                                                               §§goto(addr813);
                                                            }
                                                            §§goto(addr852);
                                                         }
                                                         addr797:
                                                      }
                                                      §§push(_loc10_.containsPoint(_loc11_,_loc12_));
                                                      if(_loc21_ || Boolean(_loc2_))
                                                      {
                                                         if(§§pop())
                                                         {
                                                            if(!_loc20_)
                                                            {
                                                               §§push(this.isOutsideActivePlayfield(new Point(_loc11_,_loc12_)));
                                                               if(!_loc20_)
                                                               {
                                                                  if(§§pop())
                                                                  {
                                                                     if(!(_loc20_ && Boolean(_loc1_)))
                                                                     {
                                                                        §§push(this._restrictionGridView);
                                                                        if(!(_loc20_ && Boolean(_loc1_)))
                                                                        {
                                                                           §§push(_loc11_);
                                                                           if(!(_loc20_ && Boolean(_loc1_)))
                                                                           {
                                                                              §§push(_loc12_);
                                                                              if(_loc21_)
                                                                              {
                                                                                 §§push(_loc2_);
                                                                                 if(_loc21_ || Boolean(this))
                                                                                 {
                                                                                    §§push(§§pop() - §§pop());
                                                                                    if(_loc21_)
                                                                                    {
                                                                                       §§push(RestrictionGridView.WHITE);
                                                                                       if(_loc21_)
                                                                                       {
                                                                                          §§pop().addTile(§§pop(),§§pop(),§§pop());
                                                                                          if(_loc20_)
                                                                                          {
                                                                                          }
                                                                                       }
                                                                                       else
                                                                                       {
                                                                                          §§goto(addr590);
                                                                                       }
                                                                                    }
                                                                                 }
                                                                                 §§goto(addr777);
                                                                              }
                                                                              §§goto(addr760);
                                                                           }
                                                                           §§goto(addr757);
                                                                        }
                                                                        else
                                                                        {
                                                                           §§goto(addr532);
                                                                        }
                                                                     }
                                                                     §§goto(addr605);
                                                                  }
                                                                  else
                                                                  {
                                                                     §§push(this._playfieldObjectsProxy);
                                                                     if(!(_loc20_ && Boolean(_loc3_)))
                                                                     {
                                                                        §§push(§§pop().isFree(new Cuboid(_loc11_,_loc12_,1,1,1,2)));
                                                                        if(!(_loc20_ && Boolean(_loc2_)))
                                                                        {
                                                                           if(!§§pop())
                                                                           {
                                                                              if(_loc21_)
                                                                              {
                                                                                 §§goto(addr485);
                                                                              }
                                                                              §§goto(addr523);
                                                                           }
                                                                           else
                                                                           {
                                                                              §§push(_loc4_.blackList);
                                                                           }
                                                                        }
                                                                     }
                                                                     §§goto(addr608);
                                                                  }
                                                               }
                                                            }
                                                         }
                                                         §§goto(addr827);
                                                      }
                                                      §§goto(addr734);
                                                   }
                                                   while(true)
                                                   {
                                                      _loc1_[_loc11_][_loc12_].blacklist = _loc4_.blackList;
                                                      if(_loc21_ || Boolean(_loc1_))
                                                      {
                                                         §§goto(addr797);
                                                      }
                                                      §§goto(addr813);
                                                   }
                                                }
                                                while(true)
                                                {
                                                   if(§§pop() >= §§pop().maxPlayFieldSize.width)
                                                   {
                                                      continue loop13;
                                                   }
                                                   if(!_loc1_[_loc11_])
                                                   {
                                                      if(_loc21_ || Boolean(this))
                                                      {
                                                         _loc1_[_loc11_] = new Array();
                                                         if(_loc21_ || Boolean(_loc3_))
                                                         {
                                                         }
                                                         §§goto(addr566);
                                                      }
                                                      §§goto(addr605);
                                                   }
                                                   §§push(0);
                                                   if(_loc20_)
                                                   {
                                                      continue;
                                                   }
                                                   _loc12_ = §§pop();
                                                   if(!(_loc20_ && Boolean(_loc1_)))
                                                   {
                                                      break;
                                                   }
                                                   §§goto(addr566);
                                                }
                                                continue loop15;
                                                addr863:
                                             }
                                          }
                                       }
                                    }
                                    while(true)
                                    {
                                       §§goto(addr863);
                                    }
                                    addr861:
                                 }
                                 while(true)
                                 {
                                    §§goto(addr861);
                                 }
                              }
                              _loc8_.sortOn(["shapePosition"],Array.NUMERIC);
                              §§goto(addr288);
                           }
                        }
                     }
                  }
               }
            }
            §§goto(addr888);
         }
         if(_loc21_ || Boolean(_loc1_))
         {
            addr888:
            §§push(this._restrictionProxy);
            if(!_loc20_)
            {
               §§pop().restrictionMatrix = _loc1_;
               §§goto(addr905);
            }
            §§pop().restrictionItem = null;
            addr905:
            if(_loc21_ || Boolean(this))
            {
               addr901:
               §§push(this._restrictionProxy);
            }
            return;
         }
         §§goto(addr901);
      }
      
      private function isOutsideActivePlayfield(param1:Point) : Boolean
      {
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = true;
         var _loc2_:ExpansionFieldObjectVo = null;
         var _loc3_:Rectangle = null;
         var _loc4_:int = 0;
         var _loc5_:* = this._playfieldExpansionsProxy.validExpansionsInactive;
         while(true)
         {
            for each(_loc2_ in _loc5_)
            {
               _loc3_ = _loc2_.matrixCoordinates;
               if(!_loc7_)
               {
                  break;
               }
               if(_loc3_.containsPoint(param1))
               {
                  if(!_loc6_)
                  {
                     break;
                  }
               }
            }
            return false;
         }
         return true;
      }
      
      private function addIsoGroups() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            §§push(this.isoScene);
            if(!(_loc2_ && _loc1_))
            {
               §§pop().addChild(this._fieldGridGroup);
               if(!_loc2_)
               {
                  addr99:
                  §§push(this.isoScene);
                  if(_loc1_ || Boolean(this))
                  {
                     §§pop().addChild(this._pierGroup);
                     if(_loc1_ || Boolean(this))
                     {
                        §§push(this.isoScene);
                        if(!_loc2_)
                        {
                           §§pop().addChild(this._groundGroup);
                           if(_loc2_ && _loc2_)
                           {
                           }
                           addr83:
                           §§push(this.isoScene);
                           if(_loc2_ && Boolean(this))
                           {
                           }
                           addr108:
                           §§pop().addChild(this._itemPlacementPreviewGrid);
                           if(_loc1_)
                           {
                           }
                        }
                     }
                     addr113:
                     §§push(this.isoScene);
                  }
                  §§pop().addChild(this._inactiveFieldPartsGroup);
                  if(!_loc2_)
                  {
                     §§push(this.isoScene);
                     if(!_loc2_)
                     {
                        §§goto(addr108);
                     }
                  }
               }
               §§push(this.isoScene);
               if(!(_loc2_ && _loc2_))
               {
                  §§pop().addChild(this._temporaryGroup);
                  if(!_loc2_)
                  {
                     §§goto(addr83);
                  }
                  §§goto(addr113);
               }
               §§goto(addr99);
            }
            §§pop().addChild(this._restrictionGroup);
         }
      }
      
      private function get isoScene() : IsoScene
      {
         return IsoScene(viewComponent);
      }
   }
}

