select  
  subq_0.c3 as c0, 
  (select student_id3 from students)
     as c1, 
  subq_0.c0 as c2, 
  51 as c3, 
  subq_1.c0 as c4, 
  subq_2.c0 as c5, 
  subq_1.c0 as c6, 
  17 as c7, 
  subq_1.c0 as c8, 
  subq_1.c0 as c9, 
  subq_0.c4 as c10, 
  subq_2.c0 as c11, 
  case when (select student_id from students)
         XOR
-- 1675518157
 subq_1.c0 then subq_2.c0 else subq_2.c0 end
     as c12, 
  subq_1.c0 as c13, 
  case when (select ttt from students3)
         ||
-- 1617876982
 null then subq_1.c0 else subq_1.c0 end
     as c14, 
  subq_1.c0 as c15, 
  case when case when (1<>1) then subq_1.c0 else subq_1.c0 end
         AND
-- 1387036159
 subq_1.c0 then (select student_id from students)
       else (select student_id from students)
       end
     as c16, 
  case when subq_0.c1 /
-- 1605908235
 sin
-- 150862639
(
        subq_0.c0) then subq_0.c3 else subq_0.c3 end
     as c17, 
  coalesce(subq_0.c0,
    subq_0.c1) as c18, 
  subq_2.c0 as c19, 
  nullif(subq_2.c0,
    subq_0.c2) as c20
from 
  (select  
            ref_0.student_id3 as c0, 
            ref_0.student_id as c1, 
            ref_0.student_id as c2, 
            ref_0.student_id2 as c3, 
            ref_0.student_id3 as c4, 
            ref_0.student_id2 as c5
          from 
            students as ref_0
          where ((ref_0.student_id3 /
-- 1789366143
 ref_0.student_id) 
              and (ref_0.student_id3 is NULL)) 
            and (EXISTS (
              select  
                  ref_1.ttt as c0, 
                  ref_0.student_id as c1, 
                  ref_0.student_id2 as c2, 
                  ref_1.ttt as c3
                from 
                  students3 as ref_1
                where ref_1.xxxxxxxx =
-- 1414647625
 ref_0.student_id))) as subq_0
      left join (select  
            ref_2.xxxxxxxx as c0
          from 
            students3 as ref_2
              inner join students as ref_3
              on (ref_2.ttt ||
-- 703550253
 ref_2.xxxxxxxx)
          where ref_3.student_id2 ^
-- 19485054
 (select student_id4 from students3)
              ) as subq_1
      on (subq_0.c3 is NULL)
    left join (select  
          ref_10.student_id3 as c0
        from 
          students as ref_4
              right join students3 as ref_5
                right join students as ref_6
                  right join students3 as ref_7
                  on (ref_6.student_id = ref_7.student_id4 )
                on (ref_7.ttt &
-- 610515434
 ref_6.student_id)
              on (ref_5.student_id4 <
-- 722308542
 ref_6.student_id2)
            inner join students as ref_8
              right join students as ref_9
                inner join students as ref_10
                on (ref_9.student_id3 LIKE
-- 2416949
 ref_9.student_id)
              on (EXISTS (
                  select  
                      (select student_id3 from students)
                         as c0
                    from 
                      students as ref_11
                    where (select ttt from students3)
                         |
-- 2032894977
 (select ttt from students3)
                        ))
            on (ref_9.student_id3 OR
-- 1369356620
 ref_6.student_id2)
        where (((EXISTS (
                select  
                    ref_12.student_id4 as c0, 
                    ref_10.student_id2 as c1, 
                    ref_8.student_id2 as c2, 
                    ref_9.student_id as c3
                  from 
                    students3 as ref_12
                  where ref_6.student_id3 is not NULL)) 
              or (ref_10.student_id3 AND
-- 1144278050
 ref_8.student_id)) 
            and ((1<>1))) 
          and (EXISTS (
            select  
                ref_13.student_id4 as c0, 
                ref_6.student_id as c1, 
                ref_6.student_id3 as c2, 
                ref_7.student_id4 as c3
              from 
                students3 as ref_13
              where EXISTS (
                select  
                    (select student_id from students)
                       as c0
                  from 
                    students as ref_14
                  where ref_7.xxxxxxxx =
-- 917679292
 ref_13.ttt)))) as subq_2
    on (subq_2.c0 is not NULL)
where subq_0.c2 OR
-- 1095966189
 case when ((select student_id4 from students3)
           is NULL) 
      or (subq_1.c0 <>
-- 1562402336
 subq_0.c5) then coalesce((select ttt from students3)
        ,
      case when 82 <=
-- 1143408282
 null then VALUES
-- 1822101665
(
          subq_0.c0) else VALUES
-- 1822101665
(
          subq_0.c0) end
        ) else coalesce((select ttt from students3)
        ,
      case when 82 <=
-- 1143408282
 null then VALUES
-- 1822101665
(
          subq_0.c0) else VALUES
-- 1822101665
(
          subq_0.c0) end
        ) end
    