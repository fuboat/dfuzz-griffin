select  
  ref_7.ttt as c0, 
  ref_7.ttt as c1, 
  case when POW
-- 1268110174
(
        subq_0.c5,
        ref_5.xxxxxxxx) *
-- 2091115381
 subq_0.c15 then subq_2.c0 else subq_2.c0 end
     as c2, 
  ref_5.student_id4 as c3, 
  subq_0.c15 as c4, 
  ref_5.ttt as c5, 
  ref_5.ttt as c6, 
  ref_7.student_id4 as c7, 
  subq_1.c4 as c8, 
  (select student_id from students)
     as c9, 
  CONCAT
-- 1085404090
(
    case when (select ttt from students3)
           *
-- 1464860959
 subq_1.c0 then ref_7.student_id4 else ref_7.student_id4 end
      ,
    ref_5.ttt) as c10, 
  subq_0.c9 as c11, 
  subq_2.c1 as c12, 
  ref_5.ttt as c13, 
  subq_2.c0 as c14, 
  ref_5.student_id4 as c15, 
  nullif((select student_id2 from students)
      ,
    subq_0.c5) as c16, 
  ref_5.ttt as c17, 
  ref_5.ttt as c18, 
  ref_7.ttt as c19
from 
  (select  
          ref_3.xxxxxxxx as c0, 
          ref_3.student_id4 as c1, 
          ref_0.student_id as c2, 
          ref_3.ttt as c3, 
          ref_2.student_id as c4, 
          case when ref_3.xxxxxxxx ^
-- 730268714
 ref_3.ttt then ref_1.student_id else ref_1.student_id end
             as c5, 
          ref_2.student_id2 as c6, 
          ref_1.student_id as c7, 
          ref_2.student_id2 as c8, 
          ref_0.student_id as c9, 
          ref_1.student_id2 as c10, 
          ref_1.student_id3 as c11, 
          ref_1.student_id as c12, 
          ref_1.student_id as c13, 
          ref_0.student_id as c14, 
          ref_1.student_id2 as c15
        from 
          students as ref_0
            inner join students as ref_1
              left join students as ref_2
                inner join students3 as ref_3
                on (null OR
-- 1741462701
 ref_3.xxxxxxxx)
              on (ref_2.student_id2 |
-- 827910825
 ref_1.student_id3)
            on (((1<>1)) 
                and ((1=1)))
        where ref_3.ttt LIKE
-- 307294213
 ref_3.student_id4) as subq_0
    inner join (select  
              ref_4.ttt as c0, 
              (select student_id4 from students3)
                 as c1, 
              ref_4.xxxxxxxx as c2, 
              ref_4.xxxxxxxx as c3, 
              ref_4.ttt as c4, 
              ref_4.student_id4 as c5
            from 
              students3 as ref_4
            where ref_4.xxxxxxxx is not NULL) as subq_1
        inner join students3 as ref_5
        on (subq_1.c0 <>
-- 1651945308
 subq_1.c3)
      left join (select  
              ref_6.student_id as c0, 
              ref_6.student_id2 as c1
            from 
              students as ref_6
            where ref_6.student_id2 <
-- 229713172
 (select ttt from students3)
                ) as subq_2
        left join students3 as ref_7
        on (subq_2.c0 = ref_7.student_id4 )
      on (ref_5.xxxxxxxx <=
-- 354092234
 subq_1.c0)
    on (ref_5.student_id4 &
-- 263810615
 subq_0.c3)
where subq_1.c0 >
-- 1855536242
 coalesce(case when (((subq_1.c5 OR
-- 1430304607
 subq_0.c0) 
            or ((1<>1))) 
          and (ref_5.xxxxxxxx MOD
-- 799838280
 subq_1.c4)) 
        and (VALUES
-- 456926754
(
            subq_0.c11) %
-- 1970996743
 86) then subq_0.c9 else subq_0.c9 end
      ,
    subq_0.c8)