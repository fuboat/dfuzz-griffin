select  
  subq_0.c1 as c0, 
  CHARSET
-- 1135050197
(
    (select student_id4 from students3)
      ) as c1, 
  subq_0.c2 as c2, 
  58 as c3, 
  subq_0.c2 as c4, 
  subq_0.c1 as c5, 
  subq_0.c1 as c6, 
  subq_0.c1 as c7, 
  subq_0.c3 as c8, 
  case when EXISTS (
      select  
          case when ref_6.student_id4 LIKE
-- 1057256109
 subq_0.c0 then subq_0.c1 else subq_0.c1 end
             as c0, 
          case when ref_6.ttt /
-- 637945550
 (select xxxxxxxx from students3)
                 then ref_3.xxxxxxxx else ref_3.xxxxxxxx end
             as c1, 
          ref_6.ttt as c2, 
          subq_0.c2 as c3, 
          case when ((select ttt from students3)
                   &
-- 1103162496
 ref_6.xxxxxxxx) 
              or ((subq_0.c3 is NULL) 
                and (EXISTS (
                  select  
                      ref_6.xxxxxxxx as c0, 
                      ref_4.xxxxxxxx as c1, 
                      ref_6.xxxxxxxx as c2, 
                      subq_0.c3 as c3, 
                      ref_3.ttt as c4, 
                      ref_3.student_id4 as c5, 
                      (select student_id2 from students)
                         as c6
                    from 
                      students as ref_8
                    where ref_7.ttt !=
-- 1539114462
 ref_7.xxxxxxxx))) then ref_5.ttt else ref_5.ttt end
             as c4, 
          subq_0.c0 as c5
        from 
          students3 as ref_3
                inner join students3 as ref_4
                on (ref_4.xxxxxxxx &
-- 807869899
 ref_3.ttt)
              inner join students3 as ref_5
              on (ref_3.ttt = ref_5.ttt )
            left join students3 as ref_6
              right join students3 as ref_7
              on (subq_0.c2 XOR
-- 1722900352
 subq_0.c0)
            on (subq_0.c3 is NULL)
        where (ref_6.xxxxxxxx &&
-- 1659510631
 71) 
          or (subq_0.c0 OR
-- 2082360401
 ref_5.xxxxxxxx)) then subq_0.c0 else subq_0.c0 end
     as c9, 
  subq_0.c3 as c10, 
  subq_0.c3 as c11, 
  subq_0.c2 as c12, 
  subq_0.c0 as c13, 
  subq_0.c3 as c14
from 
  (select  
        ref_0.student_id3 as c0, 
        ref_0.student_id as c1, 
        ref_2.student_id2 as c2, 
        ref_0.student_id as c3
      from 
        students as ref_0
          right join students3 as ref_1
            right join students as ref_2
            on (ref_1.xxxxxxxx ^
-- 2005944460
 5)
          on (((ref_1.xxxxxxxx LIKE
-- 1786055776
 ref_1.ttt) 
                or (ref_1.xxxxxxxx >=
-- 174542394
 ref_0.student_id3)) 
              and (null OR
-- 1287483036
 ref_2.student_id))
      where VALUES
-- 1960985290
(
          ref_1.xxxxxxxx) OR
-- 1921633998
 ref_1.xxxxxxxx) as subq_0
where case when case when null OR
-- 1287483036
 NOT
-- 545089965
(
            null) then null else null end
         <>
-- 1118791958
 atan
-- 493616368
(
        (select xxxxxxxx from students3)
          ,
        subq_0.c1) then nullif(coalesce(null,
        CONCAT_WS
-- 292287125
(
          subq_0.c3,
          null)),
      (select ttt from students3)
        ) else nullif(coalesce(null,
        CONCAT_WS
-- 292287125
(
          subq_0.c3,
          null)),
      (select ttt from students3)
        ) end
     !=
-- 2071065054
 case when (select ttt from students3)
         &
-- 204439060
 subq_0.c1 then (select student_id4 from students3)
       else (select student_id4 from students3)
       end
    