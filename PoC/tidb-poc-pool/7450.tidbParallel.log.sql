select  
  subq_0.c1 as c0, 
  55 as c1, 
  case when EXISTS (
      select  
          subq_0.c0 as c0, 
          ref_5.student_id as c1, 
          subq_0.c3 as c2
        from 
          students3 as ref_4
            left join students as ref_5
            on (ref_4.student_id4 !=
-- 1767261420
 ref_4.xxxxxxxx)
        where (ref_4.student_id4 !=
-- 1767261420
 (select xxxxxxxx from students3)
              ) 
          and ((1<>1))) then subq_0.c2 else subq_0.c2 end
     as c2, 
  nullif(subq_0.c2,
    subq_0.c2) as c3, 
  subq_0.c1 as c4
from 
  (select  
        ref_3.student_id3 as c0, 
        ref_2.student_id4 as c1, 
        ref_0.student_id2 as c2, 
        AES_DECRYPT
-- 306026445
(
          ref_2.ttt,
          (select xxxxxxxx from students3)
            ) as c3
      from 
        students as ref_0
              inner join students as ref_1
              on (ref_0.student_id2 = ref_1.student_id )
            right join students3 as ref_2
            on (ref_1.student_id2 >=
-- 1870912643
 ref_2.xxxxxxxx)
          inner join students as ref_3
          on ((select student_id4 from students3)
                 >
-- 1701169957
 ref_2.xxxxxxxx)
      where (1=1)) as subq_0
where coalesce(AES_DECRYPT
-- 1795690885
(
      (select xxxxxxxx from students3)
        ,
      subq_0.c0),
    case when case when ((1=1)) 
            or (EXISTS (
              select  
                  subq_0.c2 as c0, 
                  ref_6.student_id3 as c1, 
                  ref_6.student_id3 as c2, 
                  ref_6.student_id as c3, 
                  subq_0.c3 as c4, 
                  ref_6.student_id3 as c5, 
                  ref_6.student_id as c6, 
                  ref_6.student_id2 as c7
                from 
                  students as ref_6
                where (1=1))) then null else null end
           =
-- 489095609
 VALUES
-- 282222754
(
          subq_0.c0) then case when nullif(null,
            null) MOD
-- 815859315
 null then null else null end
         else case when nullif(null,
            null) MOD
-- 815859315
 null then null else null end
         end
      ) &&
-- 562824495
 subq_0.c1