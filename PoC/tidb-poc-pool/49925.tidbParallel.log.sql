select  
  ref_2.student_id3 as c0, 
  (select student_id4 from students3)
     as c1, 
  case when subq_1.c3 &&
-- 1447050500
 subq_1.c3 then case when ((ref_3.student_id <
-- 852144106
 null) 
          and (subq_1.c3 /
-- 838095899
 null)) 
        or (ref_3.student_id &
-- 1794296349
 subq_1.c3) then subq_2.c0 else subq_2.c0 end
       else case when ((ref_3.student_id <
-- 852144106
 null) 
          and (subq_1.c3 /
-- 838095899
 null)) 
        or (ref_3.student_id &
-- 1794296349
 subq_1.c3) then subq_2.c0 else subq_2.c0 end
       end
     as c2, 
  nullif(subq_0.c0,
    subq_1.c0) as c3, 
  subq_2.c1 as c4, 
  subq_2.c0 as c5
from 
  students as ref_0
    inner join (select  
                ref_1.ttt as c0
              from 
                students3 as ref_1
              where ref_1.ttt <
-- 1535406671
 ref_1.xxxxxxxx) as subq_0
          left join students as ref_2
            left join students as ref_3
            on ((select ttt from students3)
                   <
-- 1246951700
 ref_2.student_id)
          on ((subq_0.c0 MOD
-- 840791588
 null) 
              or (null OR
-- 1714066612
 null))
        inner join students as ref_4
          inner join students as ref_5
          on (ref_5.student_id2 >=
-- 1028758750
 null)
        on (subq_0.c0 !=
-- 61384897
 ref_3.student_id3)
      left join (select  
              ref_6.ttt as c0, 
              ref_6.ttt as c1, 
              ref_6.ttt as c2, 
              ref_6.xxxxxxxx as c3, 
              15 as c4
            from 
              students3 as ref_6
            where EXISTS (
              select  
                  ref_7.student_id2 as c0, 
                  ref_6.student_id4 as c1, 
                  ref_6.student_id4 as c2, 
                  79 as c3, 
                  ref_7.student_id3 as c4, 
                  ref_7.student_id as c5, 
                  ref_6.xxxxxxxx as c6, 
                  ref_7.student_id3 as c7, 
                  ref_7.student_id3 as c8, 
                  ref_6.xxxxxxxx as c9, 
                  97 as c10, 
                  ref_7.student_id2 as c11, 
                  ref_6.ttt as c12
                from 
                  students as ref_7
                where ref_6.xxxxxxxx AND
-- 1061509000
 ref_6.xxxxxxxx)) as subq_1
        left join (select  
              ref_8.student_id2 as c0, 
              ref_8.student_id3 as c1
            from 
              students as ref_8
            where (1<>1)) as subq_2
        on (subq_2.c1 <
-- 333883724
 (select ttt from students3)
              )
      on ((subq_1.c2 >
-- 1245041636
 subq_1.c3) 
          or (subq_1.c3 MOD
-- 1062057539
 subq_1.c3))
    on (ref_4.student_id is NULL)
where VALUES
-- 881982869
(
    subq_1.c1) XOR
-- 1062399683
 subq_1.c0