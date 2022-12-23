select  
  subq_1.c8 as c0, 
  subq_1.c9 as c1, 
  subq_0.c0 as c2, 
  subq_1.c16 as c3, 
  case when null =
-- 2039838784
 IS_IPV6
-- 1675814120
(
        subq_1.c6) then subq_1.c11 else subq_1.c11 end
     as c4
from 
  (select  
          ref_1.student_id2 as c0, 
          85 as c1, 
          ref_1.student_id as c2
        from 
          students as ref_0
            inner join students as ref_1
            on (null XOR
-- 264749193
 ref_1.student_id)
        where EXISTS (
          select  
              ref_0.student_id2 as c0, 
              ref_2.xxxxxxxx as c1
            from 
              students3 as ref_2
                left join students3 as ref_3
                on (ref_2.student_id4 is not NULL)
            where ref_2.ttt is NULL)) as subq_0
    right join (select  
          ref_5.student_id as c0, 
          ref_4.student_id2 as c1, 
          ref_4.student_id2 as c2, 
          ref_4.student_id2 as c3, 
          ref_5.student_id as c4, 
          ref_5.student_id3 as c5, 
          ref_5.student_id2 as c6, 
          ref_4.student_id as c7, 
          ref_4.student_id2 as c8, 
          ref_4.student_id3 as c9, 
          ref_4.student_id as c10, 
          ref_5.student_id3 as c11, 
          ref_5.student_id3 as c12, 
          coalesce(86,
            ref_5.student_id3) as c13, 
          ref_4.student_id2 as c14, 
          ref_5.student_id as c15, 
          ref_5.student_id as c16, 
          ref_5.student_id3 as c17, 
          ref_4.student_id3 as c18
        from 
          students as ref_4
            left join students as ref_5
            on (ref_5.student_id2 MOD
-- 315582171
 (select xxxxxxxx from students3)
                  )
        where ((ref_4.student_id LIKE
-- 1541112748
 ref_5.student_id) 
            or (null &
-- 1898523629
 (select ttt from students3)
                )) 
          and (ref_4.student_id2 *
-- 1719827454
 (select ttt from students3)
              )) as subq_1
    on (subq_0.c2 is NULL)
where (VALUES
-- 434957098
(
      subq_1.c12) >
-- 1347688676
 subq_1.c0) 
  or (subq_0.c0 is NULL)